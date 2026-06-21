From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osxphotos: 0.75.9 -> 0.76.1
Date: Sun, 21 Jun 2026 13:45:21 +0000
Message-ID: <533921.c4762172685@nixpkgs.nixlore.dev>
In-Reply-To: <533921@nixpkgs.nixlore.dev>
References: <533921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533921#issuecomment-4762172685
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533921`
Commit: [`fff9bd3b179a9325cd5cf794a66d72778476222e`](https://github.com/NixOS/nixpkgs/commit/fff9bd3b179a9325cd5cf794a66d72778476222e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fff9bd3b179a9325cd5cf794a66d72778476222e..pull/533921/head))
Merge: [`6b8d15529b86ea67af13788f4e349f4de17e218d`](https://github.com/NixOS/nixpkgs/commit/6b8d15529b86ea67af13788f4e349f4de17e218d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27906068755/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3q2ri66rwckfy8b7xmm2y8mz5in9s5an-python3.14-osxphotos-0.76.1-dist \
  /nix/store/53a9nih2lsc7xp9bgndnya2nrrgwpvmz-python3.13-osxphotos-0.76.1 \
  /nix/store/74s84282q9jajzc8a74w8yhhyh57mldl-python3.14-osxphotos-0.76.1 \
  /nix/store/kq8j4fyhiv8abnfmfxwijqvvvdhiif7c-python3.13-osxphotos-0.76.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c1biyjjrhwigkr1qwhszzwqbrm7ri1n2-python3.13-osxphotos-0.76.1 \
  /nix/store/6d36s5rdr2cnbickhk76wfmd7y72iizs-python3.14-osxphotos-0.76.1 \
  /nix/store/xzcv4khsdk53m7svijmlb88yn0rnsvvp-python3.13-osxphotos-0.76.1-dist \
  /nix/store/560nk5q3nndf2lxl4fn8slswf6hnw04k-python3.14-osxphotos-0.76.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.osxphotos
- python314Packages.osxphotos

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.osxphotos
- python314Packages.osxphotos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
