From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] radicle-explorer: decouple src from radicle-httpd; radicle-httpd: 0.25.0 -> 0.26.0
Date: Mon, 20 Jul 2026 19:21:11 +0000
Message-ID: <543948.c5026243856@nixpkgs.nixlore.dev>
In-Reply-To: <543948@nixpkgs.nixlore.dev>
References: <543948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543948#issuecomment-5026243856
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 543948 -a radicle-httpd.tests`
Commit: [`b10550535935895d0149636de0df94c6f0eff15c`](https://github.com/NixOS/nixpkgs/commit/b10550535935895d0149636de0df94c6f0eff15c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b10550535935895d0149636de0df94c6f0eff15c..pull/543948/head))
Merge: [`05aca4a65a0d07da9a8992da7a70c50f3883f118`](https://github.com/NixOS/nixpkgs/commit/05aca4a65a0d07da9a8992da7a70c50f3883f118)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29770551463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pa9zvl1jhlvrb3cawkcjzpniy1bgad43-vm-test-run-radicle \
  /nix/store/8w8pj78laichpvmqm2aicbzcmxx35qa0-radicle-httpd-0.26.0 \
  /nix/store/8prmyn8367nfjhlx326ska4k6g15cv07-radicle-explorer-0-unstable-2026-07-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qmxvbvbqyczma2904czhh5w7mfnpgd1b-radicle-explorer-0-unstable-2026-07-16 \
  /nix/store/xqy41dmfhiv76a320ghg30yvbkaj2qxm-radicle-httpd-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/281fvwka6jdkgkdkpwpfgqmvhdw1y0dr-radicle-explorer-0-unstable-2026-07-16 \
  /nix/store/sfpdr622x3vvwnrivljqi4f0k8fap8dr-radicle-httpd-0.26.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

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
