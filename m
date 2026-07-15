From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidyaml: 0.11.1 -> 0.16.0
Date: Wed, 15 Jul 2026 20:11:16 +0000
Message-ID: <517494.c4984847895@nixpkgs.nixlore.dev>
In-Reply-To: <517494@nixpkgs.nixlore.dev>
References: <517494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517494#issuecomment-4984847895
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 517494`
Commit: [`283560b6be32e4fdc43e3f95a0afc8d64d9ed256`](https://github.com/NixOS/nixpkgs/commit/283560b6be32e4fdc43e3f95a0afc8d64d9ed256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/283560b6be32e4fdc43e3f95a0afc8d64d9ed256..pull/517494/head))
Merge: [`54e61a52434af29cbffc34f747745bcd54bd8750`](https://github.com/NixOS/nixpkgs/commit/54e61a52434af29cbffc34f747745bcd54bd8750)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/29446981977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/pl9zfvkxn5i8zlv8wqd9h2jk314ys406-rapidyaml-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/wn5ybirnfz2i20cla9piinwsjikk48j4-rapidyaml-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/y9ij2sah91k05j3ycw022wza62zm3qjm-rapidyaml-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rapidyaml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rapidyaml

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rapidyaml
