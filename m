From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcotp: 4.1.0 -> 4.2.2
Date: Sun, 25 Oct 2026 11:39:10 +0000
Message-ID: <537947.c6397160002@nixpkgs.nixlore.dev>
In-Reply-To: <537947@nixpkgs.nixlore.dev>
References: <537947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537947#issuecomment-6397160002
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 537947`
Commit: [`01d97c2281027eb85842682e2136e0972b035fcd`](https://github.com/NixOS/nixpkgs/commit/01d97c2281027eb85842682e2136e0972b035fcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01d97c2281027eb85842682e2136e0972b035fcd..pull/537947/head))
Merge: [`049520da9ec091d0db25b41b588c1d34efc33bb2`](https://github.com/NixOS/nixpkgs/commit/049520da9ec091d0db25b41b588c1d34efc33bb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40188823172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i71miwi2kvpji332yvhpv4ch486jwxv3-libcotp-4.2.2 \
  /nix/store/g1h114sbw5qx2krbf55vc975i407v09k-otpclient-5.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a93qbjnlpm0r2pyi2yh0ldx49hg6gxvh-otpclient-5.1.8 \
  /nix/store/6papxdng12mvgrlx3a4czrzbnn09daxk-libcotp-4.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4x04zrrh9qz8cpqgc8swxzpsskvcyr9x-libcotp-4.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libcotp
- otpclient

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libcotp
- otpclient

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libcotp
