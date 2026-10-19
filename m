From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: 10.3.2 -> 10.4.0
Date: Mon, 19 Oct 2026 22:39:47 +0000
Message-ID: <575509.c6278933224@nixpkgs.nixlore.dev>
In-Reply-To: <575509@nixpkgs.nixlore.dev>
References: <575509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575509#issuecomment-6278933224
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575509`
Commit: [`dfe191e99b227b654d7ccd276242cf832871a5a5`](https://github.com/NixOS/nixpkgs/commit/dfe191e99b227b654d7ccd276242cf832871a5a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfe191e99b227b654d7ccd276242cf832871a5a5..pull/575509/head))
Merge: [`9ec1643e90f57f71ac67b3e5e4bb094f461dacb5`](https://github.com/NixOS/nixpkgs/commit/9ec1643e90f57f71ac67b3e5e4bb094f461dacb5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39334947754/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ggcabmmiirxgx8mhshpcvwam287i7hx-yacreader-10.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kiskv3wwqr7bvhfyqygh159pig6p4gr4-yacreader-10.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgfxpk64qriqfkpqhpl1wl02dyqfrmcg-yacreader-10.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yacreader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yacreader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yacreader
