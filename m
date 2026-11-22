From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: 0.9.0 -> 0.9.1
Date: Sun, 22 Nov 2026 20:07:47 +0000
Message-ID: <591774.c7084962596@nixpkgs.nixlore.dev>
In-Reply-To: <591774@nixpkgs.nixlore.dev>
References: <591774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591774#issuecomment-7084962596
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591774`
Commit: [`0fe6c2820fa37272893b4eb22e292c808b79471b`](https://github.com/NixOS/nixpkgs/commit/0fe6c2820fa37272893b4eb22e292c808b79471b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fe6c2820fa37272893b4eb22e292c808b79471b..pull/591774/head))
Merge: [`dcc9c8cd0a8db24e371620e30acafaa02f98b1e9`](https://github.com/NixOS/nixpkgs/commit/dcc9c8cd0a8db24e371620e30acafaa02f98b1e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063635225/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4aj5qkqn3b1dla4ij12r65z46v8pfd3-sqlx-cli-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmfvgq07m8l884c7kxwz0zzff1fmm9xg-sqlx-cli-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyl7xrhwfa3smlynqiipkvlfjk241z76-sqlx-cli-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlx-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqlx-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sqlx-cli
