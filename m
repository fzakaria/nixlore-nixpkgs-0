From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 1.1.0 -> 2.3.0; deadlock-mod-manager-cef: init
Date: Thu, 12 Nov 2026 23:32:13 +0000
Message-ID: <576813.c6839061305@nixpkgs.nixlore.dev>
In-Reply-To: <576813@nixpkgs.nixlore.dev>
References: <576813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576813#issuecomment-6839061305
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
╭╴❄️ zsh
├keenan in .../.cache/nixpkgs-review/pr-576813-1 via ❄️  impure (review-shell)
╰⮞ deadlock-mod-manager
[GPU Compat] Checking if WebKit DMA-BUF workaround should be enabled
[GPU Compat] Reading state file: /home/keenan/.local/share/dev.stormix.deadlock-mod-manager/state.json
[GPU Compat] Setting value: 'auto'
[GPU Compat] Auto-detecting NVIDIA on wayland...
[GPU Compat] Displays are driven by ["amdgpu"]

thread 'main' (368687) panicked at /build/deadlock-mod-manager-2.3.0-vendor/source-registry-0/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1]    368687 abort      deadlock-mod-manager
```
