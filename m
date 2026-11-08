From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: fix build
Date: Sun, 08 Nov 2026 17:56:46 +0000
Message-ID: <585005.c6725010019@nixpkgs.nixlore.dev>
In-Reply-To: <585005@nixpkgs.nixlore.dev>
References: <585005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585005#issuecomment-6725010019
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ed55270`](https://github.com/Defelo/nixpkgs-review-gha/commit/ed55270fc2cd04c365b0a2c3e50d8be5e7f1ab84))

Command: `nixpkgs-review pr 585005 --tests`
Commit: [`a74aa6c00456421bef055928aaa54b9a1e5ff755`](https://github.com/NixOS/nixpkgs/commit/a74aa6c00456421bef055928aaa54b9a1e5ff755) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a74aa6c00456421bef055928aaa54b9a1e5ff755..pull/585005/head))
Merge: [`f6c72bf75873e84dd569a84435b6d7f87de1e162`](https://github.com/NixOS/nixpkgs/commit/f6c72bf75873e84dd569a84435b6d7f87de1e162)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42506878086/attempts/1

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
  /nix/store/rxidcnzclskm4ndnbk4b4s2x2knxi4ib-termshot-0.6.1 \
  /nix/store/1k3hi1y5sqn2qd9wrbhqjk1mz42h0mf3-par-lang-0-unstable-2026-10-19 \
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
  /nix/store/5fdyj2a7b7snj5wps8g0axxy2dwc1i1x-par-lang-0-unstable-2026-10-19 \
  /nix/store/8mb98xwswzxixdf43pc2rmn7pdhri7na-uutils-findutils-0.10.0 \
  /nix/store/mhwkxv20zzmsh19qjjwbdvvjilwl3k3f-termshot-0.6.1 \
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
  /nix/store/08rp71rbyh035grc9lnrnz8fzc30cg5x-par-lang-0-unstable-2026-10-19 \
  /nix/store/mf1n7hbm4n636r1ayzq63k2mllnqyrc9-chhoto-url-7.5.5 \
  /nix/store/08c63411cy0pm36q4ld2plrs9l6kpvp2-termshot-0.6.1 \
  /nix/store/z6m6srwhafji0zczwwhdqg906yxg86fd-uutils-findutils-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- chhoto-url.tests.chhoto-url
:white_check_mark: 4 packages built:

- chhoto-url
- termshot
- uutils-findutils
- par-lang

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- chhoto-url
- termshot
- uutils-findutils
- par-lang
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- chhoto-url
- par-lang
- termshot
- uutils-findutils
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
