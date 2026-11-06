From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3a: 2.4.0 -> 2.4.1
Date: Fri, 06 Nov 2026 02:54:33 +0000
Message-ID: <583246.c6675587645@nixpkgs.nixlore.dev>
In-Reply-To: <583246@nixpkgs.nixlore.dev>
References: <583246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583246#issuecomment-6675587645
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583246`
Commit: [`2eb389e0fea895210a936b3b6ef16fbe0b2bdf95`](https://github.com/NixOS/nixpkgs/commit/2eb389e0fea895210a936b3b6ef16fbe0b2bdf95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eb389e0fea895210a936b3b6ef16fbe0b2bdf95..pull/583246/head))
Merge: [`09f4c38374b78b7390b4d7820b2e5ebfeceee382`](https://github.com/NixOS/nixpkgs/commit/09f4c38374b78b7390b4d7820b2e5ebfeceee382)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42152798767/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8ywnbz9kw8l44y7zzihlg5ldagak5w0-i3a-2.4.1-dist \
  /nix/store/f4nykv0lq8f99bsr15gaa0zllxg3sqcs-i3a-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nywkrd7mhlw6f52jwvgw4cgdnk23lflm-i3a-2.4.1-dist \
  /nix/store/kiz5hdpisx9hzfqcwxik2f50p1ysr0k2-i3a-2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cblf7sksv4ipmprbys524pyk835wnp7-i3a-2.4.1 \
  /nix/store/470ilm1205hrr0nsnwpg2xafx0fqvdqd-i3a-2.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i3a

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i3a

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- i3a
