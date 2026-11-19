From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-cli: 4.82.0 -> 4.83.0
Date: Thu, 19 Nov 2026 00:49:48 +0000
Message-ID: <589816.c6996176304@nixpkgs.nixlore.dev>
In-Reply-To: <589816@nixpkgs.nixlore.dev>
References: <589816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589816#issuecomment-6996176304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589816`
Commit: [`3cd6a8dec95bb50dbb10751fc2f163301ac574d1`](https://github.com/NixOS/nixpkgs/commit/3cd6a8dec95bb50dbb10751fc2f163301ac574d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cd6a8dec95bb50dbb10751fc2f163301ac574d1..pull/589816/head))
Merge: [`231bfd1df47fead27444028086869feddf24c431`](https://github.com/NixOS/nixpkgs/commit/231bfd1df47fead27444028086869feddf24c431)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44428732299/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f81djd421fd88l9240s7xshn0f07dm8q-confluent-cli-4.82.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wswz8475ysf759lvpjzjc4x5s6fi26km-confluent-cli-4.82.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjx7jv4kqahzp9pf6c0r9wrmry5fkabc-confluent-cli-4.82.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confluent-cli
