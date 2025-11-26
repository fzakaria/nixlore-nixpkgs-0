From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] zookeeper: 3.9.3 -> 3.9.4
Date: Wed, 26 Nov 2025 03:01:23 +0000
Message-ID: <462404.c3578739521@nixpkgs.nixlore.dev>
In-Reply-To: <462404@nixpkgs.nixlore.dev>
References: <462404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462404#issuecomment-3578739521
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462404`
Commit: [`f86c9dfcb3a74b8d4bbda33417eabd12516e9ad2`](https://github.com/NixOS/nixpkgs/commit/f86c9dfcb3a74b8d4bbda33417eabd12516e9ad2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f86c9dfcb3a74b8d4bbda33417eabd12516e9ad2..pull/462404/head))
Merge: [`afb714e4e479593f05e2b8efd37c590f9f0d86ac`](https://github.com/NixOS/nixpkgs/commit/afb714e4e479593f05e2b8efd37c590f9f0d86ac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19690893243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462404-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/90m8b7j2f1l89dldhvvjhamrbsskacip-perl5.38.2-Net-ZooKeeper-0.42pre \
  /nix/store/vrf1rflzsga9sq6ymz0qm0cp49k2jqyj-perl5.38.2-Net-ZooKeeper-0.42pre-devdoc \
  /nix/store/nl059l1jqw8gmppv8mc81qj5nrva2m2x-perl5.40.0-Net-ZooKeeper-0.42pre \
  /nix/store/fiajdq8sv9v72i28x29asqf33xxxdhhf-perl5.40.0-Net-ZooKeeper-0.42pre-devdoc \
  /nix/store/hk1viry71g8wg97y9hlfpr23znnvc958-zkfuse-3.9.4 \
  /nix/store/iy0fg18rhjh04vxl3n67ws8scxm0mbkd-zookeeper-3.9.4 \
  /nix/store/42k1inm4j3id2slvw1jjq2dwyf1pp7q8-zookeeper_mt-3.9.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462404-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/chbap69dbcm5ffjp3w7sbp4f4ksp5kb6-perl5.38.2-Net-ZooKeeper-0.42pre \
  /nix/store/3pkvbnr9xk8ym2zkc7zfnhja1qdq4hj7-perl5.38.2-Net-ZooKeeper-0.42pre-devdoc \
  /nix/store/5hh7553rd7201vddx95aqy9c77vr4w90-perl5.40.0-Net-ZooKeeper-0.42pre \
  /nix/store/6z118jpmj55hfrq12kvl9dbci161spkr-perl5.40.0-Net-ZooKeeper-0.42pre-devdoc \
  /nix/store/kgvcfdwzvgrhalazkhdpl875hwa18y42-zkfuse-3.9.4 \
  /nix/store/9d709pbiaa2qc4rf7dd4pnjx5mblbyz3-zookeeper-3.9.4 \
  /nix/store/85i11zzvyxikrlpcb0wi4lr745f33c20-zookeeper_mt-3.9.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462404-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q51jlg78ngq5hyrmpwyc3c7av5qcbk36-zookeeper_mt-3.9.4 \
  /nix/store/5vw7d54jdj1501r7cv6pa6lxp6jr2wdw-zookeeper-3.9.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462404-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0zanyy2l68j4ashjk0c60qvd5401xmgk-zookeeper_mt-3.9.4 \
  /nix/store/0k9yq6a79fphz8104p0kqfb3bkphjz28-zookeeper-3.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)
- zkfuse
- zookeeper
- zookeeper_mt

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)
- zkfuse
- zookeeper
- zookeeper_mt

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)

  :white_check_mark: 2 packages built:

- zookeeper
- zookeeper_mt

---

Error logs: `x86_64-darwin`

perl538Packages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  2 wallclock secs ( 0.14 usr  0.07 sys +  1.42 cusr  0.24 csys =  1.87 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

perlPackages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  2 wallclock secs ( 0.14 usr  0.07 sys +  1.48 cusr  0.27 csys =  1.96 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)

  :white_check_mark: 2 packages built:

- zookeeper
- zookeeper_mt

---

Error logs: `aarch64-darwin`

perl538Packages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  0 wallclock secs ( 0.02 usr  0.01 sys +  0.27 cusr  0.06 csys =  0.36 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

perlPackages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  1 wallclock secs ( 0.02 usr  0.01 sys +  0.28 cusr  0.06 csys =  0.37 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>
