From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] radicle-httpd: 0.27.0 -> 0.28.0; radicle-explorer: 0-unstable-2026-07-29 -> 0-unstable-2026-08-28
Date: Fri, 28 Aug 2026 23:44:29 +0000
Message-ID: <557548.c5458913926@nixpkgs.nixlore.dev>
In-Reply-To: <557548@nixpkgs.nixlore.dev>
References: <557548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557548#issuecomment-5458913926
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557548 -a radicle-httpd.tests`
Commit: [`e9e8c922fa973b43aa5b72c5d136c74efd75efaa`](https://github.com/NixOS/nixpkgs/commit/e9e8c922fa973b43aa5b72c5d136c74efd75efaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9e8c922fa973b43aa5b72c5d136c74efd75efaa..pull/557548/head))
Merge: [`2ecec269db2ca6910a0174df6039fef09dad9839`](https://github.com/NixOS/nixpkgs/commit/2ecec269db2ca6910a0174df6039fef09dad9839)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33220537865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z9wyj1wvc5dj57wk65ir92kc24d88hna-vm-test-run-radicle \
  /nix/store/81y34q9b5ay6p7lhia9jhv6mij0fiv20-radicle-explorer-0-unstable-2026-08-28 \
  /nix/store/9p3hwhzsiwa7r5i8lf9dhk00ai8jir51-radicle-httpd-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cpp893ykl8b4diyi84jz5gpvmip489wn-radicle-httpd-0.28.0 \
  /nix/store/six2xgpz6zr62sk95rllri507k7aw34i-radicle-explorer-0-unstable-2026-08-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ks7l6xyzfyd12fp1m4pkwxnrcfjim9kg-radicle-explorer-0-unstable-2026-08-28 \
  /nix/store/v3p1xnvivqpz72lbbybdj4knvn7l2byb-radicle-httpd-0.28.0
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
