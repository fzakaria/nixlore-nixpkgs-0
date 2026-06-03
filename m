From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cornucopia: init at 1.0.0; clorinde: drop
Date: Wed, 03 Jun 2026 13:45:26 +0000
Message-ID: <527547.c4612989156@nixpkgs.nixlore.dev>
In-Reply-To: <527547@nixpkgs.nixlore.dev>
References: <527547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527547#issuecomment-4612989156
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7c1f9fe`](https://github.com/Defelo/nixpkgs-review-gha/commit/7c1f9fef74bd5a786aa22072c1fb13b3d7210546))

Command: `nixpkgs-review pr 527547`
Commit: [`dcd2122d64726f4d3494905504ed771c52c80390`](https://github.com/NixOS/nixpkgs/commit/dcd2122d64726f4d3494905504ed771c52c80390) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcd2122d64726f4d3494905504ed771c52c80390..pull/527547/head))
Merge: [`ebb521d0017239c39e243a503ce60998b4efe6ca`](https://github.com/NixOS/nixpkgs/commit/ebb521d0017239c39e243a503ce60998b4efe6ca)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26888366303

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mvwjvrj93azxy32m2bkcgl9z7i9myhab-cornucopia-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r8997axlaqgxjv3ibkwlm44mayi5ndja-cornucopia-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zdlpd9dwdv5nhwr9c4jzrfsna4mz48n2-cornucopia-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cornucopia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cornucopia

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cornucopia
