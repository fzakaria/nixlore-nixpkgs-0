From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tsdl-ttf: 0.6 -> 0.7
Date: Sat, 31 Oct 2026 07:48:19 +0000
Message-ID: <509139.c6540793950@nixpkgs.nixlore.dev>
In-Reply-To: <509139@nixpkgs.nixlore.dev>
References: <509139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509139#issuecomment-6540793950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 509139 --eval local`
Commit: [`b68c9a45c2db6dbdf9f6307849ab175ae64005cc`](https://github.com/NixOS/nixpkgs/commit/b68c9a45c2db6dbdf9f6307849ab175ae64005cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b68c9a45c2db6dbdf9f6307849ab175ae64005cc..pull/509139/head))
Merge: [`ae4b4e18491d61a0a9c8b9c428f316a3c281688e`](https://github.com/NixOS/nixpkgs/commit/ae4b4e18491d61a0a9c8b9c428f316a3c281688e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180530284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knwhk5qimdispr0fxaqq5albs7x2sdr0-liquidsoap-2.4.6 \
  /nix/store/g68hf8jns9anf11n8cjvrgwvs40cgw0x-ocaml5.5.1-tsdl-ttf-0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x7qf1rqbxrvjz7ik1farax0cx0d17v2r-liquidsoap-2.4.6 \
  /nix/store/ifrl3p27jbjac2iv17i3vx3c9add0p34-ocaml5.5.1-tsdl-ttf-0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y098i4565s80pknggrbsln3rg8q08ngh-ocaml5.5.1-tsdl-ttf-0.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
- liquidsoap

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
- liquidsoap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ocamlPackages.tsdl-ttf (ocamlPackages_latest.tsdl-ttf)
