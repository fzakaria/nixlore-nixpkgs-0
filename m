From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metacubexd: 1.273.0 -> 1.273.1
Date: Thu, 22 Oct 2026 18:43:32 +0000
Message-ID: <562591.c6348528447@nixpkgs.nixlore.dev>
In-Reply-To: <562591@nixpkgs.nixlore.dev>
References: <562591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562591#issuecomment-6348528447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562591`
Commit: [`e54142c99381ba5a128253e2fac269eea20ff263`](https://github.com/NixOS/nixpkgs/commit/e54142c99381ba5a128253e2fac269eea20ff263) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e54142c99381ba5a128253e2fac269eea20ff263..pull/562591/head))
Merge: [`2d8b7638f8f46d41d500289352ee8123c872b204`](https://github.com/NixOS/nixpkgs/commit/2d8b7638f8f46d41d500289352ee8123c872b204)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39831343949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sq7fvfrpybf52wncd1k1yb92r73ky3ic-metacubexd-1.273.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7mk1p5688sq7b9kmc85bacxxjjas3q9-metacubexd-1.273.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nbmsv4v4i4naswpmpdlqbzgzwh5vngy-metacubexd-1.273.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metacubexd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metacubexd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metacubexd
