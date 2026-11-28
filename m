From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.jollycv: 0-unstable-2026-04-02 -> 0-unstable-2026-09-11
Date: Sat, 28 Nov 2026 03:51:41 +0000
Message-ID: <594408.c7233455255@nixpkgs.nixlore.dev>
In-Reply-To: <594408@nixpkgs.nixlore.dev>
References: <594408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594408#issuecomment-7233455255
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594408`
Commit: [`ef4fe2965399658406355a7bb705d520dd975e7d`](https://github.com/NixOS/nixpkgs/commit/ef4fe2965399658406355a7bb705d520dd975e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef4fe2965399658406355a7bb705d520dd975e7d..pull/594408/head))
Merge: [`5273c97272f7f702637594d97015235e5564f353`](https://github.com/NixOS/nixpkgs/commit/5273c97272f7f702637594d97015235e5564f353)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099275117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k7wfzdan75crh5zywbj5y8smcj506xs-retroarch-with-cores-1.22.2 \
  /nix/store/4jjxkjakg1z42yf2rbcy3s9wkq73zy9d-libretro-jollycv-0-unstable-2026-09-11 \
  /nix/store/psnzwbavz54fwxj74ncqa9srn91hnin7-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2l4xbr9jxcsyj6i3x571ipky848gz5z-libretro-jollycv-0-unstable-2026-09-11 \
  /nix/store/wdkh0ii069cjb23hzh8lxqfg3w471bj6-retroarch-with-cores-1.22.2 \
  /nix/store/21fnzdj7kq659yc9b96ddgadpzbjls6g-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.jollycv
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.jollycv
- retroarch-free
- retroarch-full
