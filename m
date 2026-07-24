From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anubis: 1.25.0 -> 1.26.0
Date: Fri, 24 Jul 2026 15:44:25 +0000
Message-ID: <545271.c5071680864@nixpkgs.nixlore.dev>
In-Reply-To: <545271@nixpkgs.nixlore.dev>
References: <545271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545271#issuecomment-5071680864
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 545271 -a anubis.tests`
Commit: [`129a5cbb8a48e045b430649a2dffec57fbb2e0ad`](https://github.com/NixOS/nixpkgs/commit/129a5cbb8a48e045b430649a2dffec57fbb2e0ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/129a5cbb8a48e045b430649a2dffec57fbb2e0ad..pull/545271/head))
Merge: [`545b776def7fe83fd3815fcc63c73f7e6de6a708`](https://github.com/NixOS/nixpkgs/commit/545b776def7fe83fd3815fcc63c73f7e6de6a708)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30105892877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bcwwg4gs3q6lsfg62flwlpqfcalvjk4h-vm-test-run-anubis \
  /nix/store/ndjd8l882y5apzf5f1fkswaykrrqfp83-anubis-1.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5mq5vifqsdb65yxyn9yj1lnk0i7yi64y-anubis-1.26.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anubis
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- anubis
:grey_question: 1 package not supported on this runner:

- anubis.tests.anubis
