From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: 0.4.4 -> 0.5.4
Date: Mon, 02 Nov 2026 09:49:58 +0000
Message-ID: <576330.c6574081213@nixpkgs.nixlore.dev>
In-Reply-To: <576330@nixpkgs.nixlore.dev>
References: <576330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576330#issuecomment-6574081213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576330`
Commit: [`ac6c25eff441cfbec80bf7b9bd71b74f2ae26949`](https://github.com/NixOS/nixpkgs/commit/ac6c25eff441cfbec80bf7b9bd71b74f2ae26949) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac6c25eff441cfbec80bf7b9bd71b74f2ae26949..pull/576330/head))
Merge: [`4f7d8add7021b70b9aa1e201db684dd94b63007f`](https://github.com/NixOS/nixpkgs/commit/4f7d8add7021b70b9aa1e201db684dd94b63007f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41422848298/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvaab5lznyd81nk1d0c4x7m1lghydfpg-chawan-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r47ppzv0lb7lhsk693j8x42zwalyd55d-chawan-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d37vp5fy0cj7g317lf31kcrkdnk62qp3-chawan-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chawan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chawan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chawan
