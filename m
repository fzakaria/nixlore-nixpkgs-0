From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: fix build on darwin with sandbox enabled
Date: Fri, 24 Jul 2026 16:51:50 +0000
Message-ID: <545280.c5072268827@nixpkgs.nixlore.dev>
In-Reply-To: <545280@nixpkgs.nixlore.dev>
References: <545280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545280#issuecomment-5072268827
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 545280 -a anubis.tests`
Commit: [`2d3b04cda6dad13303e372a17480917842074933`](https://github.com/NixOS/nixpkgs/commit/2d3b04cda6dad13303e372a17480917842074933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d3b04cda6dad13303e372a17480917842074933..pull/545280/head))
Merge: [`5745b975c4c96451e19a0ef269688ea8dee878e2`](https://github.com/NixOS/nixpkgs/commit/5745b975c4c96451e19a0ef269688ea8dee878e2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30107991273/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2n46g3hmqx01a43pqg5haj6d8lbayy6q-vm-test-run-anubis
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ar3ngvnag9lxm1nmsa60b09v32cdh0bg-anubis-1.26.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anubis.tests.anubis

---
### `aarch64-linux`
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anubis
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis
