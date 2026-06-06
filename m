From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Sat, 06 Jun 2026 14:14:13 +0000
Message-ID: <528074.c4639136737@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4639136737
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/poelzi/89005c0f761ceb1f91572acad265e5f1

Internet was slow today, rustsrc download 2-3 min

```
...
deleting '/nix/store/hpx91ffai8qn7cmm47hrb667g5d0f10l-rustc-1.93.1'
deleting '/nix/store/v3ldybfin354rlzjbkzf8nwz036gx4fh-rustc-1.90.0'
deleting unused links...
note: hard linking is currently saving 77.3 GiB
21 store paths deleted, 2.0 GiB freed
----------------------------------------------------------------------

######## [14:19:23] BUILD mrustc (0.12.0, C++ tool) ########
   targets: mrustc mrustc-minicargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/mrustc.log
   done in 0h00m41s (41s)  [cold-built]

######## [14:20:04] BUILD mrustc_bootstrap (0.12.0->1.90.0, mrustc->rustc) ########
   targets: mrustc-bootstrap
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/mrustc_bootstrap.log
   done in 0h52m20s (3140s)  [cold-built]

######## [15:12:24] BUILD rust_1_90 (1.90.0, minimal) ########
   targets: rustcBootstrapChain.rust_1_90.packages.stable.rustc rustcBootstrapChain.rust_1_90.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_90.log
   done in 0h06m34s (394s)  [cold-built]

######## [15:18:59] BUILD rust_1_91 (1.91.1, minimal) ########
   targets: rustcBootstrapChain.rust_1_91.packages.stable.rustc rustcBootstrapChain.rust_1_91.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_91.log
   done in 0h06m43s (403s)  [cold-built]

######## [15:25:43] BUILD rust_1_92 (1.92.0, minimal) ########
   targets: rustcBootstrapChain.rust_1_92.packages.stable.rustc rustcBootstrapChain.rust_1_92.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_92.log
   done in 0h07m51s (471s)  [cold-built]

######## [15:33:34] BUILD rust_1_93 (1.93.1, minimal) ########
   targets: rustcBootstrapChain.rust_1_93.packages.stable.rustc rustcBootstrapChain.rust_1_93.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_93.log
   done in 0h09m13s (553s)  [cold-built]

######## [15:42:48] BUILD rust_1_94 (1.94.1, minimal) ########
   targets: rustcBootstrapChain.rust_1_94.packages.stable.rustc rustcBootstrapChain.rust_1_94.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_94.log
   done in 0h06m53s (413s)  [cold-built]

######## [15:49:42] BUILD rust_1_95 (1.95.0, minimal) ########
   targets: rustcBootstrapChain.rust_1_95.packages.stable.rustc rustcBootstrapChain.rust_1_95.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_95.log
   done in 0h06m30s (390s)  [cold-built]

######## [15:56:13] BUILD rust_1_96 (1.96.0, FULL) ########
   targets: rustcBootstrapChain.rust_1_96.packages.stable.rustc rustcBootstrapChain.rust_1_96.packages.stable.cargo
   log    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/rust_1_96.log
   done in 0h11m56s (716s)  [cold-built]
mrustc -> rustc source-bootstrap : COLD build timing
date    : 20260606-141859
host    : Linux 7.0.10 x86_64
cpu     : AMD Ryzen Threadripper PRO 9975WX 32-Cores
cores   : 64 logical
memory  : 220 GiB
nix     : nix (Nix) 2.34.7
cores/job (this run): 64
openssl self-test    : SKIPPED (--openssl-nocheck; host AF_ALG blacklisted)

stage      version          mode      wall           result
-----      -------          ----      ----           ------
mrustc     0.12.0           C++ tool  0h00m41s       cold-built
mrustc_bootstrap 0.12.0->1.90.0   mrustc->rustc 0h52m20s       cold-built
rust_1_90  1.90.0           minimal   0h06m34s       cold-built
rust_1_91  1.91.1           minimal   0h06m43s       cold-built
rust_1_92  1.92.0           minimal   0h07m51s       cold-built
rust_1_93  1.93.1           minimal   0h09m13s       cold-built
rust_1_94  1.94.1           minimal   0h06m53s       cold-built
rust_1_95  1.95.0           minimal   0h06m30s       cold-built
rust_1_96  1.96.0           FULL      0h11m56s       cold-built

TOTAL cold chain wall-clock: 1h48m46s (6526 s)
### Cold source-bootstrap build timing

Machine: AMD Ryzen Threadripper PRO 9975WX 32-Cores, 64 threads, 220 GiB RAM. Built with `--cores 64`. Each stage cold (store path deleted first; chain outputs are never cached).

| Stage | Version | Mode | Wall clock |
|---|---|---|---|
| mrustc | 0.12.0 | C++ tool | 0h00m41s |
| mrustc_bootstrap | 0.12.0->1.90.0 | mrustc->rustc | 0h52m20s |
| rust_1_90 | 1.90.0 | minimal | 0h06m34s |
| rust_1_91 | 1.91.1 | minimal | 0h06m43s |
| rust_1_92 | 1.92.0 | minimal | 0h07m51s |
| rust_1_93 | 1.93.1 | minimal | 0h09m13s |
| rust_1_94 | 1.94.1 | minimal | 0h06m53s |
| rust_1_95 | 1.95.0 | minimal | 0h06m30s |
| rust_1_96 | 1.96.0 | FULL | 0h11m56s |
| **total** | mrustc -> 1.96.0 | cold | **1h48m46s** |

report: /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/report.txt
md    : /home/poelzi/nix/bootstrap-rust/bootstrap-timing-20260606-141859/report.md
```
