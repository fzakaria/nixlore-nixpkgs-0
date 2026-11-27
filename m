From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-machete: 0.10.0 -> 0.10.1
Date: Fri, 27 Nov 2026 05:08:47 +0000
Message-ID: <593646.c7210387233@nixpkgs.nixlore.dev>
In-Reply-To: <593646@nixpkgs.nixlore.dev>
References: <593646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593646#issuecomment-7210387233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593646`
Commit: [`f6dee2cfbe6f32475038ea8620c9fe9872f7fa91`](https://github.com/NixOS/nixpkgs/commit/f6dee2cfbe6f32475038ea8620c9fe9872f7fa91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6dee2cfbe6f32475038ea8620c9fe9872f7fa91..pull/593646/head))
Merge: [`12d87cbca6322e01cf4b03fd986c9a9b80106715`](https://github.com/NixOS/nixpkgs/commit/12d87cbca6322e01cf4b03fd986c9a9b80106715)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45943156078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65miac09rpvyfsxccnckwa1kx4nlr3ib-cargo-machete-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12h4ph0hy2hwhl9mn3pykkc4n2g6r3ss-cargo-machete-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pxppsrzd90qn5blxjwzq6f46ipamdn4z-cargo-machete-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-machete

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-machete

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-machete
