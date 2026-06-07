From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalar-fastapi: 1.6.1 -> 1.8.2
Date: Sun, 07 Jun 2026 04:25:06 +0000
Message-ID: <529018.c4641408417@nixpkgs.nixlore.dev>
In-Reply-To: <529018@nixpkgs.nixlore.dev>
References: <529018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529018#issuecomment-4641408417
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529018`
Commit: [`c0c72e9823b894589608aa0cd6beb9ba8b171444`](https://github.com/NixOS/nixpkgs/commit/c0c72e9823b894589608aa0cd6beb9ba8b171444) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0c72e9823b894589608aa0cd6beb9ba8b171444..pull/529018/head))
Merge: [`e1d32b858e8729e834d205afbf7dab6a13174a4c`](https://github.com/NixOS/nixpkgs/commit/e1d32b858e8729e834d205afbf7dab6a13174a4c)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27082471123

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529018-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/04adakg8lc28k5ssjz7cnqdyncm2pg4c-python3.13-scalar-fastapi-1.8.2 \
  /nix/store/1nbvbgfibwqqhgf2pyqi8mpl5gy4kzmd-python3.13-scalar-fastapi-1.8.2-dist \
  /nix/store/lw886pyhfa8zzkc38y1dgx5l92yv54ms-python3.14-scalar-fastapi-1.8.2 \
  /nix/store/6idvvkdvw0vrp8ap1hjmsay0n9y738m7-python3.14-scalar-fastapi-1.8.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529018-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mmy1l3rk9w76y0vak34si48hsmnjyma8-python3.13-scalar-fastapi-1.8.2 \
  /nix/store/3z1qk1pq8f5hjz8f25q25bdia8n5rdmq-python3.13-scalar-fastapi-1.8.2-dist \
  /nix/store/ywd57wlbk0imz9qiv3hmg9fjhwx6s7dc-python3.14-scalar-fastapi-1.8.2 \
  /nix/store/l3qvvaf3rd0g1n5iihh4g66r14cmgxjr-python3.14-scalar-fastapi-1.8.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529018-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z5yv71wa83g9cj1a6v2dxia4snak857h-python3.13-scalar-fastapi-1.8.2 \
  /nix/store/d6mhp8qy1cyhqcajim7c1jc9f0zn2sa9-python3.13-scalar-fastapi-1.8.2-dist \
  /nix/store/bv56windnj99091myfxzk174a68rdg29-python3.14-scalar-fastapi-1.8.2 \
  /nix/store/mv5a9bckxk8jqfrvmvqsrfsfl8jfjbr7-python3.14-scalar-fastapi-1.8.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529018-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dbbc32mfcxvxw8rflgfqckicszbhnjhx-python3.13-scalar-fastapi-1.8.2 \
  /nix/store/6597casln6am14vhdnbzpz7s7a98s1nq-python3.13-scalar-fastapi-1.8.2-dist \
  /nix/store/yp5wmg4lm2382684raqyhv39rn4vabzw-python3.14-scalar-fastapi-1.8.2 \
  /nix/store/7pav3bjq0xsjv39b4wapsq4g2ippvryd-python3.14-scalar-fastapi-1.8.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.scalar-fastapi
- python314Packages.scalar-fastapi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.scalar-fastapi
- python314Packages.scalar-fastapi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.scalar-fastapi
- python314Packages.scalar-fastapi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.scalar-fastapi
- python314Packages.scalar-fastapi
