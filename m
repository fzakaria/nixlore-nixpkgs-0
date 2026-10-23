From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso-wayland: 2.4.0 -> 2.4.1
Date: Fri, 23 Oct 2026 02:40:08 +0000
Message-ID: <559286.c6356078240@nixpkgs.nixlore.dev>
In-Reply-To: <559286@nixpkgs.nixlore.dev>
References: <559286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559286#issuecomment-6356078240
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559286`
Commit: [`8f7074583b7cb4f62d64841f6a076f496b195b36`](https://github.com/NixOS/nixpkgs/commit/8f7074583b7cb4f62d64841f6a076f496b195b36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f7074583b7cb4f62d64841f6a076f496b195b36..pull/559286/head))
Merge: [`7a8a6a3beb96b1f6e4cfa6c8ab9e451ffe6fb609`](https://github.com/NixOS/nixpkgs/commit/7a8a6a3beb96b1f6e4cfa6c8ab9e451ffe6fb609)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890065338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qc3nq2cvr816pkiwzyrwy4zqqrws7my-espanso-2.4.1 \
  /nix/store/nbjz15lpkrbyrpj3aqghr73ypvnsr0q4-espanso-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh3yi994bjfxds73fpfw034x4gqbp5r3-espanso-2.4.1 \
  /nix/store/g29ls987600jdbqmq3ihj2pmn39w4yva-espanso-2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1n5jzspbh5m9j2bfwfg9jhnh960b52rz-espanso-2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- espanso
- espanso-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- espanso
- espanso-wayland

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- espanso (espanso-wayland)
