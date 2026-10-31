From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmarkit: 0.3.0 -> 0.4.0
Date: Sat, 31 Oct 2026 12:50:31 +0000
Message-ID: <493811.c6543581586@nixpkgs.nixlore.dev>
In-Reply-To: <493811@nixpkgs.nixlore.dev>
References: <493811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493811#issuecomment-6543581586
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 493811 --eval local`
Commit: [`8d212972bfbdbbe9515d804a53990af7429ed99a`](https://github.com/NixOS/nixpkgs/commit/8d212972bfbdbbe9515d804a53990af7429ed99a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d212972bfbdbbe9515d804a53990af7429ed99a..pull/493811/head))
Merge: [`b576c67fd5a05d0b0fb6783cc0231b56f5de0507`](https://github.com/NixOS/nixpkgs/commit/b576c67fd5a05d0b0fb6783cc0231b56f5de0507)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41200901834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m67vsh7vq7jc4d4y3yg2avd3q4f8m5jz-ocaml5.5.1-soupault-5.3.0 \
  /nix/store/dvvq10kb9i98dc97n0004r42wfnvi5hv-cmarkit-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q96sic9h7i88zyp8rx61jcr6bd8hl7zh-cmarkit-0.4.0 \
  /nix/store/3hqlsp1hqi28b1al9wr28q3lnjll1hkl-ocaml5.5.1-soupault-5.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw15kb657c9lw0z1nry1rly93rqkdv3l-ocaml5.5.1-soupault-5.3.0 \
  /nix/store/qm473dxr6cr7m539pfikjwwlhhc1ipn0-cmarkit-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.cmarkit (ocamlPackages_latest.cmarkit)
- soupault

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.cmarkit (ocamlPackages_latest.cmarkit)
- soupault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.cmarkit (ocamlPackages_latest.cmarkit)
- soupault
