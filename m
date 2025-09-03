From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.11.1-etke46 -> 0.11.1-etke47
Date: Wed, 03 Sep 2025 13:22:03 +0000
Message-ID: <439850.c3249241082@nixpkgs.nixlore.dev>
In-Reply-To: <439850@nixpkgs.nixlore.dev>
References: <439850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439850#issuecomment-3249241082
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439850`
Commit: [`27522714f935652a33ea4db247d31b4b50a24d4b`](https://github.com/NixOS/nixpkgs/commit/27522714f935652a33ea4db247d31b4b50a24d4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27522714f935652a33ea4db247d31b4b50a24d4b..pull/439850/head))
Merge: [`a96000ffbd7df7f3fd3421017decd63ee0dc45cf`](https://github.com/NixOS/nixpkgs/commit/a96000ffbd7df7f3fd3421017decd63ee0dc45cf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17434432753

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0w8zmw12iixfip6gbcbg0qdakrsig71v-synapse-admin-etkecc-0.11.1-etke47
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439850-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/45h6dpaiv96cdl27iwsmdlh1r81fqlla-synapse-admin-etkecc-0.11.1-etke47
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439850-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9hr5gxmajbhaqd8s64zmq82nwnwpsvkg-synapse-admin-etkecc-0.11.1-etke47
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439850-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d6dnsmp1qwcaz9zrij6nvxdrljf55yd6-synapse-admin-etkecc-0.11.1-etke47
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
