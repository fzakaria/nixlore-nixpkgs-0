From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: 3.7.1 -> 3.8.1
Date: Mon, 19 Oct 2026 11:30:11 +0000
Message-ID: <575650.c6266170513@nixpkgs.nixlore.dev>
In-Reply-To: <575650@nixpkgs.nixlore.dev>
References: <575650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575650#issuecomment-6266170513
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575650`
Commit: [`2eca81b99789798f032b654f5f9d4b679241376f`](https://github.com/NixOS/nixpkgs/commit/2eca81b99789798f032b654f5f9d4b679241376f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eca81b99789798f032b654f5f9d4b679241376f..pull/575650/head))
Merge: [`fe0ef045b094254912d7baad67f746ab30acce2d`](https://github.com/NixOS/nixpkgs/commit/fe0ef045b094254912d7baad67f746ab30acce2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39244236806/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mhk6w63px1amxqxrcv1bmg6y0gjb41s-dysk-3.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6agbgp94xnbpggybsnynvk6776dq9ywg-dysk-3.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w35yr2f1g5w1d96jq5l4scsrga03y9db-dysk-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dysk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dysk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dysk
