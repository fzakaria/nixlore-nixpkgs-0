From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-26.05] tmux: 3.7 -> 3.7b, tmuxp: 1.71.0 -> 1.73.0, python3Packages.libtmux: 0.59.0 -> 0.60.0
Date: Thu, 17 Sep 2026 23:45:06 +0000
Message-ID: <538510.c5722750280@nixpkgs.nixlore.dev>
In-Reply-To: <538510@nixpkgs.nixlore.dev>
References: <538510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538510#issuecomment-5722750280
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 43fcf030e73bcc7ba54980147572bb213abe71a9 → 4a8380e85b01d06224b7a7acc14123d4d0c8e595

Expand this for a reproducible command.
```sh
npb --base 43fcf030e73bcc7ba54980147572bb213abe71a9 --head b8e319966cbb832309c34e7e0101f7989d932a6f --patch b8e319966cbb832309c34e7e0101f7989d932a6f...4a8380e85b01d06224b7a7acc14123d4d0c8e595 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 1 package
- `tmuxp`

✅ → ✅ · 24 packages
- `airgeddon`
- `arsenal`
- `byobu`
- `clerk`
- `germinal.tests.test`
- `germinal`
- `hollywood`
- `hostmux`
- `overmind`
- `python313Packages.libtmux`
- `python313Packages.presenterm-export`
- `python314Packages.libtmux`
- `python314Packages.presenterm-export`
- `skim.tests.version`
- `skim`
- `tmpi`
- `tmux-cssh`
- `tmuxPlugins.lazy-restore`
- `tmuxPlugins.pass`
- `tmux`
- `vimPlugins.cmp-tmux`
- `vimPlugins.skim-vim`
- `vimPlugins.skim`
- `wemux`

### `aarch64-linux`

✅ → ❌ · 1 package
- `tmuxp`

✅ → ✅ · 24 packages
- `airgeddon`
- `arsenal`
- `byobu`
- `clerk`
- `germinal.tests.test`
- `germinal`
- `hollywood`
- `hostmux`
- `overmind`
- `python313Packages.libtmux`
- `python313Packages.presenterm-export`
- `python314Packages.libtmux`
- `python314Packages.presenterm-export`
- `skim.tests.version`
- `skim`
- `tmpi`
- `tmux-cssh`
- `tmuxPlugins.lazy-restore`
- `tmuxPlugins.pass`
- `tmux`
- `vimPlugins.cmp-tmux`
- `vimPlugins.skim-vim`
- `vimPlugins.skim`
- `wemux`

### `aarch64-darwin`

✅ → ❌ · 2 packages
- `python313Packages.libtmux`
- `python314Packages.libtmux`

✅ → 🚫 · 4 packages
- `arsenal`
- `python313Packages.presenterm-export`
- `python314Packages.presenterm-export`
- `tmuxp`

✅ → ✅ · 14 packages
- `byobu`
- `germinal`
- `hostmux`
- `overmind`
- `skim.tests.version`
- `skim`
- `tmux-cssh`
- `tmuxPlugins.lazy-restore`
- `tmuxPlugins.pass`
- `tmux`
- `vimPlugins.cmp-tmux`
- `vimPlugins.skim-vim`
- `vimPlugins.skim`
- `wemux`

❔ → ❔ · 1 package
- `germinal.tests.test`
