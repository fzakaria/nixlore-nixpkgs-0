From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] radicle-httpd: 0.30.0 -> 0.31.0, enable structuredAttrs; radicle-explorer: 0-unstable-2026-10-23 -> 0-unstable-2026-11-09
Date: Mon, 09 Nov 2026 14:43:00 +0000
Message-ID: <585493.c6742864889@nixpkgs.nixlore.dev>
In-Reply-To: <585493@nixpkgs.nixlore.dev>
References: <585493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585493#issuecomment-6742864889
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 585493 --tests`
Commit: [`9219134a2af17da7463ee329b4415f01d5310aaf`](https://github.com/NixOS/nixpkgs/commit/9219134a2af17da7463ee329b4415f01d5310aaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9219134a2af17da7463ee329b4415f01d5310aaf..pull/585493/head))
Merge: [`72a0e8b9ee49b2333e51aed693bccd8fe6f14d82`](https://github.com/NixOS/nixpkgs/commit/72a0e8b9ee49b2333e51aed693bccd8fe6f14d82)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42633141283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c16zlqdrr7805v4k4a4x0vlnkhnp5l3r-vm-test-run-radicle \
  /nix/store/0bjafvdsrah7z07lh0krzyx0xd1ih7ki-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/j9174hk4mjq5qhsvpwnzvc8nqwldkd8g-radicle-httpd-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kgdrn16vi8cf61mi2i0wzm1px11zzrim-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/1zk81kf1qyd7g0j6qjbn1b2f62cy5zr2-radicle-httpd-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/48m8jxbr0hfirrdp0dj6jnki0wnlck5r-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/bx5w8d6h25i212x0jlbi9r31qk19mkb5-radicle-httpd-0.31.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
