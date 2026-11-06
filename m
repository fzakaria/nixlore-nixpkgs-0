From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 3.2.4 -> 3.2.5
Date: Fri, 06 Nov 2026 02:41:03 +0000
Message-ID: <583443.c6675397383@nixpkgs.nixlore.dev>
In-Reply-To: <583443@nixpkgs.nixlore.dev>
References: <583443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583443#issuecomment-6675397383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583443`
Commit: [`b4bf1397f0faafbf3dca59183e5ad68c728ccaa7`](https://github.com/NixOS/nixpkgs/commit/b4bf1397f0faafbf3dca59183e5ad68c728ccaa7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4bf1397f0faafbf3dca59183e5ad68c728ccaa7..pull/583443/head))
Merge: [`4f95ac6ceb6126cdb8ddd638955c9daca0fa3d54`](https://github.com/NixOS/nixpkgs/commit/4f95ac6ceb6126cdb8ddd638955c9daca0fa3d54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42151519997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7z47h8razrwhm4aph8nlblp8slww252-testssl.sh-3.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kc2qapclr9ddllpxyaahl33hcg01r8j-testssl.sh-3.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm22h28f05aq34sprgk1y62z6y3jrg25-testssl.sh-3.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- testssl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- testssl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- testssl
