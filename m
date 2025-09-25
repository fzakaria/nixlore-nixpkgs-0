From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: 12.16.2 -> 12.16.3
Date: Thu, 25 Sep 2025 05:03:17 +0000
Message-ID: <445936.c3332157369@nixpkgs.nixlore.dev>
In-Reply-To: <445936@nixpkgs.nixlore.dev>
References: <445936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445936#issuecomment-3332157369
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445936 -a glitchtip.tests`
Commit: [`1c647140a5d8dbc2804b1a3e800c18ebdd99baa5`](https://github.com/NixOS/nixpkgs/commit/1c647140a5d8dbc2804b1a3e800c18ebdd99baa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c647140a5d8dbc2804b1a3e800c18ebdd99baa5..pull/445936/head))
Merge: [`64bd329486f4e460b97383f81720200a68ea046a`](https://github.com/NixOS/nixpkgs/commit/64bd329486f4e460b97383f81720200a68ea046a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17997059773

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445936-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bv9yl8facakyzzxqjpbkmd112b7zhml5-blint-2.4.1 \
  /nix/store/6s798016891p56sg88sla0ajxq9p24ql-blint-2.4.1-dist \
  /nix/store/yk5v7y4f2jxq0aba97yi8nj6chwaf8z5-glitchtip-5.1.1 \
  /nix/store/z1pg9p5ac3ic5f10mpwzqlx46is23lvr-vm-test-run-glitchtip \
  /nix/store/4v37b7kajf71gcm0xx8blvvgg0h8ayap-python3.12-symbolic-12.16.3 \
  /nix/store/17a6cmr3x8r0z5xbdp8h1h34693i2a0g-python3.12-symbolic-12.16.3-dist \
  /nix/store/fj75i4wl7qckpvdfbhb6qqni6bg3m36d-python3.13-symbolic-12.16.3 \
  /nix/store/6qqw9h1s7cav7lm95z9dbxhdkhxyf0rv-python3.13-symbolic-12.16.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445936-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y47z7avd9jf8b5gjxr9fijmnnyw28r8k-blint-2.4.1 \
  /nix/store/njwxvpr8zmia20g7jbmi3ca7i0dk82xj-blint-2.4.1-dist \
  /nix/store/f87a6g0pw3aca9wd5ym44fjwyznr4r2h-glitchtip-5.1.1 \
  /nix/store/0iq2fl8f2s8k4rbsbm5f6vfjcigwqd3d-python3.12-symbolic-12.16.3 \
  /nix/store/r27az5nv5yy95fy24injnnyp66hjsh5z-python3.12-symbolic-12.16.3-dist \
  /nix/store/1k1f42lvczg0vh4ij1wpv6qh9xyqmv9w-python3.13-symbolic-12.16.3 \
  /nix/store/ywyn2lziianmhvq7hrbx0iw6704855xj-python3.13-symbolic-12.16.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445936-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dwv3bizj9d4w5v8ck8bn2wgpzglb33gk-blint-2.4.1 \
  /nix/store/81vifg087wdq5j0c84k6179vclivhf1d-blint-2.4.1-dist \
  /nix/store/9ak3d448jsys3w32hrg3j40s72p6xzkc-python3.12-symbolic-12.16.3 \
  /nix/store/lw8ymjjrmxcm3ibqnppi6xc3nahvgg68-python3.12-symbolic-12.16.3-dist \
  /nix/store/bhlv6zidzifhb9m5brfcpw9hxid26hbl-python3.13-symbolic-12.16.3 \
  /nix/store/bry36lr67rli6pjk2jma2zh8l4mc842p-python3.13-symbolic-12.16.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445936-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b7lkhsklh3gdwy5xiw83k8b3px896gcy-blint-2.4.1 \
  /nix/store/rw0l41y1sszyg87rnmp8n4n7ik4s7f1w-blint-2.4.1-dist \
  /nix/store/bvyy771inadnl9xx843q1p949l518874-python3.12-symbolic-12.16.3 \
  /nix/store/3c413pk7xmn7qvbs644r56mnch28gzcz-python3.12-symbolic-12.16.3-dist \
  /nix/store/dwqc2gd10sngygkygxs22fj938hr9ypf-python3.13-symbolic-12.16.3 \
  /nix/store/68dz8g7948gk3fizdk8nf78z9n4cirav-python3.13-symbolic-12.16.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- blint
- blint.dist
- glitchtip
- glitchtip.tests.glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- blint
- blint.dist
- glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip
