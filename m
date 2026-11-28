From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: 2.0.78 -> 2.0.79
Date: Sat, 28 Nov 2026 07:24:46 +0000
Message-ID: <594428.c7235922688@nixpkgs.nixlore.dev>
In-Reply-To: <594428@nixpkgs.nixlore.dev>
References: <594428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594428#issuecomment-7235922688
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594428`
Commit: [`edea898204fe7f7e1f2a6c86fdf4794fabd74c84`](https://github.com/NixOS/nixpkgs/commit/edea898204fe7f7e1f2a6c86fdf4794fabd74c84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edea898204fe7f7e1f2a6c86fdf4794fabd74c84..pull/594428/head))
Merge: [`0da1bc0eedda9940a4e67d5525b5d77d46e93d44`](https://github.com/NixOS/nixpkgs/commit/0da1bc0eedda9940a4e67d5525b5d77d46e93d44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46120546486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79cqcv8sfp1mv20mvjd9gqyjkj6bjlwp-munin-2.0.79
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnjirrib8yfr4f45a9kvi6l8235qlbxy-munin-2.0.79
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk8b9735il1pkgri34027099c145hk2m-munin-2.0.79
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- munin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- munin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- munin
