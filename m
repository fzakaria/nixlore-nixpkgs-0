From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 28.1.0 -> 28.2.0
Date: Mon, 19 Oct 2026 11:04:45 +0000
Message-ID: <575742.c6265728349@nixpkgs.nixlore.dev>
In-Reply-To: <575742@nixpkgs.nixlore.dev>
References: <575742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575742#issuecomment-6265728349
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575742`
Commit: [`b4464f5e431394f24be4d458bb94a3fbe0842747`](https://github.com/NixOS/nixpkgs/commit/b4464f5e431394f24be4d458bb94a3fbe0842747) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4464f5e431394f24be4d458bb94a3fbe0842747..pull/575742/head))
Merge: [`92e8230a46ed76e9a181b80ba2ef10a31ead85e9`](https://github.com/NixOS/nixpkgs/commit/92e8230a46ed76e9a181b80ba2ef10a31ead85e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39240720170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9r6jx9gz928spsj0walzdsmbh2jwqmx-gitea-28.2.0 \
  /nix/store/wln4shllhbq7pdjgq1v54ibxx08qfx1k-gitea-28.2.0-data
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qycbs815qf7bbcmmqvp99zhqidm81nig-gitea-28.2.0-data \
  /nix/store/1avbji5q9n1hfc78z6grgyw3g1a4vml6-gitea-28.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pi2zxl3ddid3037b3plbd4qfiqcbajd-gitea-28.2.0-data \
  /nix/store/ac2sgxq27xnkpqixj7lar6nwwn94fhl3-gitea-28.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea
