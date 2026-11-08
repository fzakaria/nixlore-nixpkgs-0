From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: fix build
Date: Sun, 08 Nov 2026 17:26:42 +0000
Message-ID: <585005.c6724665357@nixpkgs.nixlore.dev>
In-Reply-To: <585005@nixpkgs.nixlore.dev>
References: <585005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585005#issuecomment-6724665357
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ed55270`](https://github.com/Defelo/nixpkgs-review-gha/commit/ed55270fc2cd04c365b0a2c3e50d8be5e7f1ab84))

Command: `nixpkgs-review pr 585005 --tests`
Commit: [`4c23fd702d1d575e2add884892b1af05e0915cd2`](https://github.com/NixOS/nixpkgs/commit/4c23fd702d1d575e2add884892b1af05e0915cd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c23fd702d1d575e2add884892b1af05e0915cd2..pull/585005/head))
Merge: [`9704de7ec81e7a59c13c824d7a878669dc8af007`](https://github.com/NixOS/nixpkgs/commit/9704de7ec81e7a59c13c824d7a878669dc8af007)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42502945341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9nq10zv2xpcjkmbg9arxld1lqkif4k59-uutils-findutils-0.10.0 \
  /nix/store/r2bjp548wr78jygandgjly9n41395b6k-vm-test-run-chhoto-url \
  /nix/store/5zjijinwzfyzafqy25x2swxff9nf04nx-chhoto-url-7.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8mb98xwswzxixdf43pc2rmn7pdhri7na-uutils-findutils-0.10.0 \
  /nix/store/xh163z1s0kq6flajk0qchp07j8ycr7p1-chhoto-url-7.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mf1n7hbm4n636r1ayzq63k2mllnqyrc9-chhoto-url-7.5.5 \
  /nix/store/z6m6srwhafji0zczwwhdqg906yxg86fd-uutils-findutils-0.10.0
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- par-lang
:white_check_mark: 1 test built:

- chhoto-url.tests.chhoto-url
:white_check_mark: 2 packages built:

- uutils-findutils
- chhoto-url

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- par-lang
:white_check_mark: 2 packages built:

- chhoto-url
- uutils-findutils
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- par-lang
:white_check_mark: 2 packages built:

- chhoto-url
- uutils-findutils
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
