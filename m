From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 5.5.1 -> 6.3.0
Date: Wed, 04 Nov 2026 20:38:19 +0000
Message-ID: <551703.c6641528881@nixpkgs.nixlore.dev>
In-Reply-To: <551703@nixpkgs.nixlore.dev>
References: <551703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551703#issuecomment-6641528881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 551703`
Commit: [`f450ebe57f41a2517dde8c4cbe51019aef6691cf`](https://github.com/NixOS/nixpkgs/commit/f450ebe57f41a2517dde8c4cbe51019aef6691cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f450ebe57f41a2517dde8c4cbe51019aef6691cf..pull/551703/head))
Merge: [`76ad97493ec656ff21c9105919bc05411a008b66`](https://github.com/NixOS/nixpkgs/commit/76ad97493ec656ff21c9105919bc05411a008b66)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41906498993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrsq9wxnjvy00amv8j9l056ik1wml6f8-adminer-6.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dirdxgasbrskmavjjhrh3vaiww3809p-adminer-6.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnxkx8aw39rm0bl476q09qh2v2ikh0aw-adminer-6.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adminer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adminer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- adminer
