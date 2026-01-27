From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Tue, 27 Jan 2026 19:10:07 +0000
Message-ID: <484230.c3807008768@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230#issuecomment-3807008768
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484230 (base: `20b923f3`, head: `7a004a6a`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484230 \
  --nixpkgs /home/jrestivo/dev/nixpkgs \
  --remote-builder jrestivo@100.104.74.94 \
  --remote-system aarch64-linux \
  --remote-build-jobs 2 \
  --build-jobs 2 \
  --eval-workers 1 \
  --false-positive \
  --verify-full-drvs \
  --save-location /srv/srcbot \
  --log-base-url https://nixos-arm.tail5ca7.ts.net/srcbot-srv/ \
  --remote-gc-threshold 180G \
  --remote-gc-keep-days 1
```
**Status**: 120/120 packages passed, 0 failed across 2 architectures

### x86_64-linux (local)

60 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.nixpkgs-manual.package.log) |
| tmuxPlugins.battery | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_battery.package.log) |
| tmuxPlugins.better-mouse-mode | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_better-mouse-mode.package.log) |
| tmuxPlugins.catppuccin | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_catppuccin.package.log) |
| tmuxPlugins.continuum | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_continuum.package.log) |
| tmuxPlugins.copy-toolkit | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_copy-toolkit.package.log) |
| tmuxPlugins.copycat | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_copycat.package.log) |
| tmuxPlugins.cpu | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_cpu.package.log) |
| tmuxPlugins.ctrlw | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_ctrlw.package.log) |
| tmuxPlugins.dotbar | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_dotbar.package.log) |
| tmuxPlugins.dracula | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_dracula.package.log) |
| tmuxPlugins.extrakto | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_extrakto.package.log) |
| tmuxPlugins.fingers | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_fingers.package.log) |
| tmuxPlugins.fpp | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_fpp.package.log) |
| tmuxPlugins.fuzzback | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_fuzzback.package.log) |
| tmuxPlugins.fzf-tmux-url | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_fzf-tmux-url.package.log) |
| tmuxPlugins.gruvbox | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_gruvbox.package.log) |
| tmuxPlugins.harpoon | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_harpoon.package.log) |
| tmuxPlugins.jump | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_jump.package.log) |
| tmuxPlugins.kanagawa | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_kanagawa.package.log) |
| tmuxPlugins.lazy-restore | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_lazy-restore.package.log) |
| tmuxPlugins.logging | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_logging.package.log) |
| tmuxPlugins.maildir-counter | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_maildir-counter.package.log) |
| tmuxPlugins.minimal-tmux-status | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_minimal-tmux-status.package.log) |
| tmuxPlugins.mode-indicator | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_mode-indicator.package.log) |
| tmuxPlugins.net-speed | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_net-speed.package.log) |
| tmuxPlugins.nord | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_nord.package.log) |
| tmuxPlugins.onedark-theme | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_onedark-theme.package.log) |
| tmuxPlugins.online-status | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_online-status.package.log) |
| tmuxPlugins.open | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_open.package.log) |
| tmuxPlugins.pain-control | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_pain-control.package.log) |
| tmuxPlugins.pass | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_pass.package.log) |
| tmuxPlugins.plumb | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_plumb.package.log) |
| tmuxPlugins.power-theme | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_power-theme.package.log) |
| tmuxPlugins.prefix-highlight | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_prefix-highlight.package.log) |
| tmuxPlugins.resurrect | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_resurrect.package.log) |
| tmuxPlugins.rose-pine | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_rose-pine.package.log) |
| tmuxPlugins.sensible | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_sensible.package.log) |
| tmuxPlugins.session-wizard | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_session-wizard.package.log) |
| tmuxPlugins.sessionist | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_sessionist.package.log) |
| tmuxPlugins.sidebar | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_sidebar.package.log) |
| tmuxPlugins.sysstat | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_sysstat.package.log) |
| tmuxPlugins.t-smart-tmux-session-manager | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_t-smart-tmux-session-manager.package.log) |
| tmuxPlugins.tilish | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tilish.package.log) |
| tmuxPlugins.tmux-colors-solarized | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-colors-solarized.package.log) |
| tmuxPlugins.tmux-floax | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-floax.package.log) |
| tmuxPlugins.tmux-fzf | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-fzf.package.log) |
| tmuxPlugins.tmux-nova | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-nova.package.log) |
| tmuxPlugins.tmux-powerline | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-powerline.package.log) |
| tmuxPlugins.tmux-session-manager | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-session-manager.package.log) |
| tmuxPlugins.tmux-sessionx | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-sessionx.package.log) |
| tmuxPlugins.tmux-thumbs | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-thumbs.package.log) |
| tmuxPlugins.tmux-toggle-popup | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-toggle-popup.package.log) |
| tmuxPlugins.tmux-which-key | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tmux-which-key.package.log) |
| tmuxPlugins.tokyo-night-tmux | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_tokyo-night-tmux.package.log) |
| tmuxPlugins.urlview | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_urlview.package.log) |
| tmuxPlugins.vim-tmux-focus-events | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_vim-tmux-focus-events.package.log) |
| tmuxPlugins.vim-tmux-navigator | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_vim-tmux-navigator.package.log) |
| tmuxPlugins.weather | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_weather.package.log) |
| tmuxPlugins.yank | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/x86_64-linux.tmuxPlugins_yank.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

60 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.nixpkgs-manual.package.log) |
| tmuxPlugins.battery | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_battery.package.log) |
| tmuxPlugins.better-mouse-mode | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_better-mouse-mode.package.log) |
| tmuxPlugins.catppuccin | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_catppuccin.package.log) |
| tmuxPlugins.continuum | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_continuum.package.log) |
| tmuxPlugins.copy-toolkit | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_copy-toolkit.package.log) |
| tmuxPlugins.copycat | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_copycat.package.log) |
| tmuxPlugins.cpu | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_cpu.package.log) |
| tmuxPlugins.ctrlw | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_ctrlw.package.log) |
| tmuxPlugins.dotbar | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_dotbar.package.log) |
| tmuxPlugins.dracula | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_dracula.package.log) |
| tmuxPlugins.extrakto | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_extrakto.package.log) |
| tmuxPlugins.fingers | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_fingers.package.log) |
| tmuxPlugins.fpp | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_fpp.package.log) |
| tmuxPlugins.fuzzback | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_fuzzback.package.log) |
| tmuxPlugins.fzf-tmux-url | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_fzf-tmux-url.package.log) |
| tmuxPlugins.gruvbox | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_gruvbox.package.log) |
| tmuxPlugins.harpoon | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_harpoon.package.log) |
| tmuxPlugins.jump | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_jump.package.log) |
| tmuxPlugins.kanagawa | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_kanagawa.package.log) |
| tmuxPlugins.lazy-restore | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_lazy-restore.package.log) |
| tmuxPlugins.logging | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_logging.package.log) |
| tmuxPlugins.maildir-counter | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_maildir-counter.package.log) |
| tmuxPlugins.minimal-tmux-status | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_minimal-tmux-status.package.log) |
| tmuxPlugins.mode-indicator | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_mode-indicator.package.log) |
| tmuxPlugins.net-speed | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_net-speed.package.log) |
| tmuxPlugins.nord | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_nord.package.log) |
| tmuxPlugins.onedark-theme | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_onedark-theme.package.log) |
| tmuxPlugins.online-status | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_online-status.package.log) |
| tmuxPlugins.open | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_open.package.log) |
| tmuxPlugins.pain-control | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_pain-control.package.log) |
| tmuxPlugins.pass | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_pass.package.log) |
| tmuxPlugins.plumb | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_plumb.package.log) |
| tmuxPlugins.power-theme | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_power-theme.package.log) |
| tmuxPlugins.prefix-highlight | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_prefix-highlight.package.log) |
| tmuxPlugins.resurrect | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_resurrect.package.log) |
| tmuxPlugins.rose-pine | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_rose-pine.package.log) |
| tmuxPlugins.sensible | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_sensible.package.log) |
| tmuxPlugins.session-wizard | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_session-wizard.package.log) |
| tmuxPlugins.sessionist | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_sessionist.package.log) |
| tmuxPlugins.sidebar | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_sidebar.package.log) |
| tmuxPlugins.sysstat | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_sysstat.package.log) |
| tmuxPlugins.t-smart-tmux-session-manager | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_t-smart-tmux-session-manager.package.log) |
| tmuxPlugins.tilish | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tilish.package.log) |
| tmuxPlugins.tmux-colors-solarized | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-colors-solarized.package.log) |
| tmuxPlugins.tmux-floax | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-floax.package.log) |
| tmuxPlugins.tmux-fzf | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-fzf.package.log) |
| tmuxPlugins.tmux-nova | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-nova.package.log) |
| tmuxPlugins.tmux-powerline | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-powerline.package.log) |
| tmuxPlugins.tmux-session-manager | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-session-manager.package.log) |
| tmuxPlugins.tmux-sessionx | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-sessionx.package.log) |
| tmuxPlugins.tmux-thumbs | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-thumbs.package.log) |
| tmuxPlugins.tmux-toggle-popup | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-toggle-popup.package.log) |
| tmuxPlugins.tmux-which-key | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tmux-which-key.package.log) |
| tmuxPlugins.tokyo-night-tmux | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_tokyo-night-tmux.package.log) |
| tmuxPlugins.urlview | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_urlview.package.log) |
| tmuxPlugins.vim-tmux-focus-events | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_vim-tmux-focus-events.package.log) |
| tmuxPlugins.vim-tmux-navigator | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_vim-tmux-navigator.package.log) |
| tmuxPlugins.weather | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_weather.package.log) |
| tmuxPlugins.yank | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484230/aarch64-linux.tmuxPlugins_yank.package.log) |
