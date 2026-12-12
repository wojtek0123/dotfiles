# .bashrc
eval "$(zoxide init bash)"

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# ~/.bashrc
# Cycle through completions with Tab instead of listing them all at once
bind '"\t":menu-complete'
bind '"\e[Z":menu-complete-backward'

# Case-insensitive completion
bind 'set completion-ignore-case on'

# Treat hyphens and underscores as equivalent during completion
bind 'set completion-map-case on'

# Show all matches immediately on first Tab instead of ringing/beeping
bind 'set show-all-if-ambiguous on'

# Color-code completions by file type (like ls --color)
bind 'set colored-stats on'

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc


alias nv="nvim ."
alias e="exit"
export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"


# pnpm
export PNPM_HOME="/home/wojtek/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
