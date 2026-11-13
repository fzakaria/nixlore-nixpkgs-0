From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-mtg: 2.0.15 -> 2.0.16
Date: Fri, 13 Nov 2026 07:06:37 +0000
Message-ID: <587528.c6846562957@nixpkgs.nixlore.dev>
In-Reply-To: <587528@nixpkgs.nixlore.dev>
References: <587528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587528#issuecomment-6846562957
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587528`
Commit: [`2488d25cbac8ef69f078e44ac2fc24aa8b990e0e`](https://github.com/NixOS/nixpkgs/commit/2488d25cbac8ef69f078e44ac2fc24aa8b990e0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2488d25cbac8ef69f078e44ac2fc24aa8b990e0e..pull/587528/head))
Merge: [`c8d4913f561b258ee98e16945e65a84d3b85a7ee`](https://github.com/NixOS/nixpkgs/commit/c8d4913f561b258ee98e16945e65a84d3b85a7ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43381772142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xjj2md4dh48pbwf11fivxn3n305b7da5-forge-mtg-2.0.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lihsnwm5qn5cavvn3m4h8vryn97as53-forge-mtg-2.0.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynaijvy2rc3syf81mxnjdjb711r1dgv8-forge-mtg-2.0.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- forge-mtg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- forge-mtg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- forge-mtg
