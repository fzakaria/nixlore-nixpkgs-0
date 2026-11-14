From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vals: 0.47.0 -> 0.51.1
Date: Sat, 14 Nov 2026 23:20:52 +0000
Message-ID: <588310.c6885808211@nixpkgs.nixlore.dev>
In-Reply-To: <588310@nixpkgs.nixlore.dev>
References: <588310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588310#issuecomment-6885808211
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588310`
Commit: [`2f0b51de303509bf2ff6bf90b5670704c79edd57`](https://github.com/NixOS/nixpkgs/commit/2f0b51de303509bf2ff6bf90b5670704c79edd57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f0b51de303509bf2ff6bf90b5670704c79edd57..pull/588310/head))
Merge: [`b0881e5066f7d648ae7264adf7a48bbcd14ba4e8`](https://github.com/NixOS/nixpkgs/commit/b0881e5066f7d648ae7264adf7a48bbcd14ba4e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648273345/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxvqaqk23n8i343i9msmbsxi07fcsgb7-vals-0.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dx370vd28z992xls0b46y2wsw4dwl8pv-vals-0.51.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7545xdadv41yhx3xpb3ialdgwdj6az7-vals-0.51.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vals

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vals

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vals
