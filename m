From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat-ngx: 2026.10.15 -> 2026.10.16
Date: Tue, 20 Oct 2026 03:51:17 +0000
Message-ID: <575016.c6282942215@nixpkgs.nixlore.dev>
In-Reply-To: <575016@nixpkgs.nixlore.dev>
References: <575016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575016#issuecomment-6282942215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575016`
Commit: [`8af29a546527541f0feb1b7821f0c66f121f2542`](https://github.com/NixOS/nixpkgs/commit/8af29a546527541f0feb1b7821f0c66f121f2542) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8af29a546527541f0feb1b7821f0c66f121f2542..pull/575016/head))
Merge: [`21f2f29b2fee96e364e612b39776192ec57264e1`](https://github.com/NixOS/nixpkgs/commit/21f2f29b2fee96e364e612b39776192ec57264e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39365534084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvcs3637la0mwr6p5npy9grin5d2f8ym-pinchflat-ngx-2026.10.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rhnjbiig960xi5fyawq9kixgfc0ak4x9-pinchflat-ngx-2026.10.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ks03vf6zp0sc1lxpjh6yjc70p2h31l1-pinchflat-ngx-2026.10.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinchflat-ngx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pinchflat-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pinchflat-ngx
