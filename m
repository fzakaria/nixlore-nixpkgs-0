From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.44.11 -> 0.45.6
Date: Fri, 13 Nov 2026 07:45:56 +0000
Message-ID: <587402.c6847221656@nixpkgs.nixlore.dev>
In-Reply-To: <587402@nixpkgs.nixlore.dev>
References: <587402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587402#issuecomment-6847221656
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587402`
Commit: [`3fdce10ef8b0c06bc2d2c2217dd704d147f5d4ef`](https://github.com/NixOS/nixpkgs/commit/3fdce10ef8b0c06bc2d2c2217dd704d147f5d4ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fdce10ef8b0c06bc2d2c2217dd704d147f5d4ef..pull/587402/head))
Merge: [`6fde9ea3b7e23debd2c3dd63e7bbf51178e3c8ef`](https://github.com/NixOS/nixpkgs/commit/6fde9ea3b7e23debd2c3dd63e7bbf51178e3c8ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43387323983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4qz8857zr40rbijbdhac62mybvcvh6p-infisical-0.45.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pavgjnq5xvpjf90mj0xh3b2p0m9cmfnn-infisical-0.45.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bs91301hkz9xqik27s89b4ajg17jnwmc-infisical-0.45.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- infisical
