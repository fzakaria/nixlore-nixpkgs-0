From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [testing] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Wed, 22 Oct 2025 15:42:50 +0000
Message-ID: <445695.c3433076567@nixpkgs.nixlore.dev>
In-Reply-To: <445695@nixpkgs.nixlore.dev>
References: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695#issuecomment-3433076567
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445695 -p duckdb -p python312Packages.duckdb -p python313Packages.duckdb`
Commit: [`a2f82a9d639c5b01d575c8e6cf2b58a160ed9b6e`](https://github.com/NixOS/nixpkgs/commit/a2f82a9d639c5b01d575c8e6cf2b58a160ed9b6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2f82a9d639c5b01d575c8e6cf2b58a160ed9b6e..pull/445695/head))
Merge: [`de1020ffd2bf1dcd2b6f989fab854e87683e2b9f`](https://github.com/NixOS/nixpkgs/commit/de1020ffd2bf1dcd2b6f989fab854e87683e2b9f)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18717565125

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/16a61n1f9y44qbkbh9w91a3p1bzrr9fh-duckdb-1.4.1 \
  /nix/store/kdmpakpz8sqr8zzpm8a22b6rr5139y92-duckdb-1.4.1-dev \
  /nix/store/2rrvkfn288iaw2d96bj7xx2dlsfcgw0a-duckdb-1.4.1-lib \
  /nix/store/bii6rwmcqm2hc5whbjjk007vja97dj37-python3.12-duckdb-1.4.1 \
  /nix/store/q8dqcr9w5rd602y7rjzdymyi63fdgjb4-python3.12-duckdb-1.4.1-dist \
  /nix/store/w4ih11hnl5fr9y9q4qw4fgs1nsp8lgd7-python3.13-duckdb-1.4.1 \
  /nix/store/qv0m8jimfyrzhpm5j3b9z66igjlzjjas-python3.13-duckdb-1.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445695-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/85r9i1i0nmy04520f3044846j30slclx-duckdb-1.4.1 \
  /nix/store/1xm65hc239pchg5wjqmwgf76xghmisjp-duckdb-1.4.1-dev \
  /nix/store/x6xc7yws0prk0isvlkk10wn8zccac8cv-duckdb-1.4.1-lib \
  /nix/store/lm5x4j6kysg9w3xd35947d43qp75chjs-python3.12-duckdb-1.4.1 \
  /nix/store/lcq6zx6xkpzrvv6kpyag165k802lsi2j-python3.12-duckdb-1.4.1-dist \
  /nix/store/0k52r6j93p3f7q2dllaxsrm3k9zffqig-python3.13-duckdb-1.4.1 \
  /nix/store/p2yvr6vmxcrcgx9wq1ih9jvr7y4hlnkr-python3.13-duckdb-1.4.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445695-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/k09p905s4s9p9k8fn0iw63z30b899a5v-duckdb-1.4.1 \
  /nix/store/wyvl3mngfn01inprwwg7fmj1z24yp4rm-duckdb-1.4.1-dev \
  /nix/store/jlwh3rvzh7v67liz6ssm9cc3vrjxbi2b-duckdb-1.4.1-lib \
  /nix/store/5i6fbm513i6hhnjxz6r6qxhi09cgqdqv-python3.12-duckdb-1.4.1 \
  /nix/store/xxbyrk1j19kgbqxmrfqvfjcmzbqw7b55-python3.12-duckdb-1.4.1-dist \
  /nix/store/mspypx5syhwg8d2f8sksf66sf11zmhkn-python3.13-duckdb-1.4.1 \
  /nix/store/7lpvdwr7s57n239r90599hsv42qr9snr-python3.13-duckdb-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445695-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/qpfyvlgdhq71vymaib74qq86yyyqjfgj-duckdb-1.4.1 \
  /nix/store/pd6z6lpz473c936izkizapz9jjv15zj6-duckdb-1.4.1-dev \
  /nix/store/fbv86fdj2bfnl33rzhnwbzpfwf93dhlp-duckdb-1.4.1-lib \
  /nix/store/5iq38ab04ayx9ych307vydqhqp7gch8i-python3.12-duckdb-1.4.1 \
  /nix/store/9rv3g9lhn529m859xqidk6f7m0yszxhc-python3.12-duckdb-1.4.1-dist \
  /nix/store/zgcc9fwv0v3395fk930kmvnirjwnbg06-python3.13-duckdb-1.4.1 \
  /nix/store/rbynrjprhbhn307md0skabpc5nyywc7f-python3.13-duckdb-1.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
