From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.8.1 -> 1.9.1
Date: Fri, 24 Oct 2025 18:12:14 +0000
Message-ID: <451818.c3444328213@nixpkgs.nixlore.dev>
In-Reply-To: <451818@nixpkgs.nixlore.dev>
References: <451818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451818#issuecomment-3444328213
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build:
```
$ nix build github:nixos/nixpkgs/26f6bf9d4ab28d633c56334d5f3784eb52c711b7#vinegar --no-link --print-build-logs
source>
source> trying https://github.com/vinegarhq/vinegar/archive/refs/tags/v1.9.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
dont-load-bitmap-only-ttf-fonts.patch>
dont-load-bitmap-only-ttf-fonts.patch> trying https://raw.githubusercontent.com/vinegarhq/wine-builds/7b88b2e2d1d77a514793a5c9668f027c6caa6de4/dont-load-bitmap-only-ttf-fonts.patch
dont-load-bitmap-only-ttf-fonts.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
dont-load-bitmap-only-ttf-fonts.patch>                                  Dload  Upload   Total   Spent    Left  Speed
xfixes-hide-cursor.patch>
xfixes-hide-cursor.patch> trying https://raw.githubusercontent.com/vinegarhq/wine-builds/7b88b2e2d1d77a514793a5c9668f027c6caa6de4/xfixes-hide-cursor.patch
xfixes-hide-cursor.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
xfixes-hide-cursor.patch>                                  Dload  Upload   Total   Spent    Left  Speed
dont-load-bitmap-only-ttf-fonts.patch> 100  2067  100  2067    0     0   6382      0 --:--:-- --:--:-- --:--:--  6379
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
error: hash mismatch in fixed-output derivation '/nix/store/zk3iw2b6dyibnacv6pjkqgljq4znvac2-dont-load-bitmap-only-ttf-fonts.patch.drv':
         specified: sha256-Fd/6t7Nvbkstr6WtxxBpPYd5FwwDDq+hk4O5Stqw65M=
            got:    sha256-SKLD+E9EtdictvuEd63FtNf19C+JScG/NV+M1+sfJ3E=
error: 1 dependencies of derivation '/nix/store/y7js0m35ivilxkim2rbkls25pkawljwm-wine64-staging-10.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l2y5m2xgsjr0c6vvp8apqdisbgbpzsdn-vinegar-1.9.1.drv' failed to build
```
