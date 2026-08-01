From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Sat, 01 Aug 2026 11:02:02 +0000
Message-ID: <542871.c5151136420@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5151136420
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 542871`
Commit: [`d9557d17c20c145d266365fa96228967b0120ca8`](https://github.com/NixOS/nixpkgs/commit/d9557d17c20c145d266365fa96228967b0120ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9557d17c20c145d266365fa96228967b0120ca8..pull/542871/head))
Merge: [`802ae05563278cf63443426e2ee56c5a6474dd7c`](https://github.com/NixOS/nixpkgs/commit/802ae05563278cf63443426e2ee56c5a6474dd7c)

Triggered by @aduh95 (14309773)
Logs: https://github.com/aduh95/nixpkgs-review-gha/actions/runs/30691905962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/grcq50p3ywm0ipp2i957mx0panp86vfs-rstudio-2026.04.0+526-wrapper \
  /nix/store/ckyr44mwvqcz7q1b2x7a4n646q6w3skr-rstudio-2026.04.0+526 \
  /nix/store/04v6j0d26kd0w477iy1kw2ahnhzkvzp7-python3.13-rpy2-3.6.7-dist \
  /nix/store/l5plcn4g9gcv1sdn6xyjj6byb6w5x8dm-python3.14-cnvkit-0.9.13 \
  /nix/store/9v0ks6676fngx0wpm9m6nwglklvlpj0y-resorter-0-unstable-2023-07-14 \
  /nix/store/r4mdi18mdki8jp9gg1wll8lrrmk5jr8s-python3.14-rpy2-3.6.7 \
  /nix/store/4y58jjlhbm3g2wb2hq8k2mjw83z9jgwl-python3.14-rchitect-0.4.10-dist \
  /nix/store/0qqfi2yj9vnc8197bmblw60kydvbqvj7-pyspread-2.4.5 \
  /nix/store/ixrb0s5hchg22fgpwkqh856y4lx7xf8d-python3.14-rpy2-3.6.7-dist \
  /nix/store/38dq89isfbdz56vaykhcv47lmjrlpz9x-python3.14-cnvkit-0.9.13-dist \
  /nix/store/jjxvd7nxd5y80vhlvq7fxyp82pn7mxwn-python3.13-cnvkit-0.9.13-dist \
  /nix/store/1ibll0xxpsnvv1pihqanmjvncf7xvnca-macaulay2-1.26.06 \
  /nix/store/amp12irgh543nnzl4njhkqafan2w1ynb-spip-0-unstable-2023-04-19 \
  /nix/store/sx1vkccnv6sbjwgrbjh9rcjhs41lrv2a-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/cn7dr4w0yy4c97yq3idj7dpxgx3z2l9a-pyspread-2.4.5-dist \
  /nix/store/0qnlwsgmcxx0vmpb4nf3ygf1mqrykb4v-python3.13-rchitect-0.4.10 \
  /nix/store/nh5hpcb04h0knm8vapm36njpq9brk9xl-python3.13-rchitect-0.4.10-dist \
  /nix/store/46hd2igj6z3sh7y7ha2wq85zwq8i8x37-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/kb4q2z2qkg8mjhssvghzw579rcls0xwj-rstudio-2026.04.0+526 \
  /nix/store/wy5pqdsbjfgww0dpmyqi8l2ypy3zjbrm-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/3c15ip0ys16mks19vb1dlzzm4hfvjwi6-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/63g35zpm70lpx0g2ygacbfxsqxm8i86b-radian-0.6.15-dist \
  /nix/store/8x253br04m0q22i7srjjih06d0dqxjnj-rstudio-2026.04.0+526-wrapper \
  /nix/store/bl7gadhlrjpygdz04skkb5q7p79cdms7-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/awz1hzskac697jfz32dg995bbniwk8gy-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/ii8npl0zx7slidn6yxaqg6jvw9w0wlsa-python3.13-cnvkit-0.9.13 \
  /nix/store/5c0803048jn3nmy6j8lp2kxq36l64fcv-python3.13-rpy2-3.6.7 \
  /nix/store/6hyz1yqxs3d8mkir0zqyzgcd64bjjslq-radian-0.6.15 \
  /nix/store/jplhvvdvxz36ckb71kpxlbmgbx3c20rr-python3.14-rchitect-0.4.10 \
  /nix/store/4kd1kgdvqr1qq988ya0cxqyhwnsqjqqw-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/z258w1gxa6hdhz6b1i480sxg6qff9nkb-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/smkq8cjj6haff7w01pdyx51hmp5pn36x-quarto-1.9.37
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/5br0gs28nm9l1zz3lzm9saw9imqh91sk-python3.13-cnvkit-0.9.13 \
  /nix/store/1hrsfmf1p0fngh9gyx5n4s21a1l6drqa-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/f4cgz0fyp7lpdvqir3r74yprnhh7rbaj-python3.13-rpy2-3.6.7 \
  /nix/store/xm8sk5s4qm737c7g915q7vbs26sry5lg-python3.13-rpy2-3.6.7-dist \
  /nix/store/fq4f44qkf040jhnb0cpp4qc7vskw67vc-macaulay2-1.26.06 \
  /nix/store/r5hjpwm3s9b9g773a72l8d5h778av05n-rstudio-2026.04.0+526-wrapper \
  /nix/store/awncnpx8c6lk3pdqhsgs46h3kmy9rznj-pyspread-2.4.5 \
  /nix/store/ksmw10qd4zfd4j5sdjmp7n4bykiz7cvm-python3.14-rpy2-3.6.7-dist \
  /nix/store/cy1x2v04jl9w5r6rwjiwwwk7ws4b6hb8-python3.13-cnvkit-0.9.13-dist \
  /nix/store/lm7qdvj7hk1ws546cjhsxlsb8xgq2x7w-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/g1d8rsz354lfjzk7qz18w7jm8bfs6lja-rstudio-2026.04.0+526-wrapper \
  /nix/store/rcghd6p208jvzwqj7yl5vhq7svn6rrcd-python3.14-rchitect-0.4.10 \
  /nix/store/ldbcg1v4csj4i2mc83ry4vkhyv7am7hn-rstudio-2026.04.0+526 \
  /nix/store/z1mi7qdzv9m1x8wcps6bisllsa3hxvs4-quarto-1.9.37 \
  /nix/store/7xp4v5iv09p32dmjwnggy1rcv1zy6p2h-python3.14-cnvkit-0.9.13 \
  /nix/store/ia379985wnqpv2bp17ax8n2hsynpq7p0-spip-0-unstable-2023-04-19 \
  /nix/store/yg8zwzcmpqkjc2iqk1jkjmjngllh4pmy-python3.13-rchitect-0.4.10 \
  /nix/store/jnjxrk3cm4vr2x5z0sqhv6gd2ax4qbr3-resorter-0-unstable-2023-07-14 \
  /nix/store/k4hwjcc8v5kwjw3kpv4gp8vq25i1a8xw-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/0pz8n4749dx5avk96smb2kxlis2fn1qr-radian-0.6.15 \
  /nix/store/6gis9m52y0kcfhfbbsa1vndmrzxbfdc0-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/a5v8dy0dcrxim82l96vp8xkyyddmzr8z-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/zjmx3zwk6fkh7fcwr75gdhyhilsa65hk-python3.14-rpy2-3.6.7 \
  /nix/store/58v31wyvmpp0s2y5vv3s59n8pa02f8kr-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/9jpl8q31nrmfdk27zmqc2kglxn0cya8j-python3.14-cnvkit-0.9.13-dist \
  /nix/store/n8vpxsb9dzs0dhmnabsn7rf379976xvj-rstudio-2026.04.0+526 \
  /nix/store/jfxsj7xv77djnnvahqm7cd7zf34bnp6z-python3.13-rchitect-0.4.10-dist \
  /nix/store/an3l4k93sp3xyfq093ca0vh9mdlammy6-radian-0.6.15-dist \
  /nix/store/l3jmr4z3rcjg489lw47v9n0sk4qggdvr-python3.14-rchitect-0.4.10-dist \
  /nix/store/b9z5x7j0n28vx26x5n28kg7ix81h4jk8-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/jsj4vd28yph1v155cnlww9sgsbfm6rcm-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/bclihdmmmcpcnz7769qd7h1vlwmgbayg-pyspread-2.4.5-dist
```
---
### `x86_64-linux`
:x: 7 packages failed to build:

- git-unroll
- jasp-desktop
- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- vscode-extensions.reditorsupport.r
:white_check_mark: 20 packages built:

- macaulay2
- pyspread
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spip

---
### `aarch64-linux`
:x: 7 packages failed to build:

- git-unroll
- jasp-desktop
- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- vscode-extensions.reditorsupport.r
:white_check_mark: 20 packages built:

- macaulay2
- pyspread
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spip
