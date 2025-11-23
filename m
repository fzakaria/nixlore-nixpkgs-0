From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: 12.16.3 -> 12.17.0
Date: Sun, 23 Nov 2025 15:40:57 +0000
Message-ID: <464245.c3568089947@nixpkgs.nixlore.dev>
In-Reply-To: <464245@nixpkgs.nixlore.dev>
References: <464245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464245#issuecomment-3568089947
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464245 -a glitchtip.tests`
Commit: [`c5e18a2d054d40a8e3545110315c55e8f4d7754d`](https://github.com/NixOS/nixpkgs/commit/c5e18a2d054d40a8e3545110315c55e8f4d7754d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5e18a2d054d40a8e3545110315c55e8f4d7754d..pull/464245/head))
Merge: [`f05fdbd2ada83abcbb99a19ade9e0b2710cc87a5`](https://github.com/NixOS/nixpkgs/commit/f05fdbd2ada83abcbb99a19ade9e0b2710cc87a5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19613037382

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464245-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ysx0ifmrg01agmgxni1wykl3g08q4q7c-blint-3.0.5 \
  /nix/store/p4ghik2pz0sayqchh5ykn6sk6iz6xvaw-blint-3.0.5-dist \
  /nix/store/78n6lg9q53blp09fgkmc47r09dspd835-glitchtip-5.1.1 \
  /nix/store/g58ji319r5fzph2s4askqrfx94rdfdfr-vm-test-run-glitchtip \
  /nix/store/av1byh7rj34mn6vyfif6bczg9z77q8mp-python3.12-symbolic-12.17.0 \
  /nix/store/aifwbx4r225mfyqvyh24mzszkbz3a3ah-python3.12-symbolic-12.17.0-dist \
  /nix/store/cn8zx316abx2n203kbyqlnici93ks601-python3.13-symbolic-12.17.0 \
  /nix/store/906vp5as5ng1hrycsphm4mwmvz29yyzs-python3.13-symbolic-12.17.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464245-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xwrh9c0lka5gv8jqm13dwa2wydb0sfi1-blint-3.0.5 \
  /nix/store/lyvslxl8z6x02jckysv5kc0njqd11zpa-blint-3.0.5-dist \
  /nix/store/vphl6gby25zsswkbg7sw5p7v5330i2z4-glitchtip-5.1.1 \
  /nix/store/z9gr6vvvnb6wa808as3gisy4dd1kr9ml-python3.12-symbolic-12.17.0 \
  /nix/store/v6nsrjd6qf5jcgh7pvxvkfsrz8pkl1ga-python3.12-symbolic-12.17.0-dist \
  /nix/store/y7b509l7gh5v0hdbfs87xlwg1g59iybq-python3.13-symbolic-12.17.0 \
  /nix/store/x1c2yzp3jsxzgj1drpmj3kj4zavd1r5v-python3.13-symbolic-12.17.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464245-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dvkww6srinyns7jnj3knpgp61gmiy5k6-blint-3.0.5 \
  /nix/store/pd6vkbh8rrck6zwc1h4jmakh5r484qi7-blint-3.0.5-dist \
  /nix/store/harb8fkwba2djs877sn1p6nqc69qvj16-glitchtip-5.1.1 \
  /nix/store/6ms31l83vidjby1ca9r8hj4fdfj4839y-python3.12-symbolic-12.17.0 \
  /nix/store/l51y9a9n44a396q2avcx9ifkzyay2ckc-python3.12-symbolic-12.17.0-dist \
  /nix/store/05y7vwwkmbsdcsgqak10zz2x2rfn75v8-python3.13-symbolic-12.17.0 \
  /nix/store/sgwmcpr48sx7w8lyp49zmyxpjfdwvh71-python3.13-symbolic-12.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464245-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/54j1v8nwgygv73vhanq2530rm4krn9ci-blint-3.0.5 \
  /nix/store/g4bdqvfn5zyw73bqb2xkbf9p4qi5fv80-blint-3.0.5-dist \
  /nix/store/a88hqpzpqgymnaj49a37674irnf7q8z1-glitchtip-5.1.1 \
  /nix/store/76dbcq1c8idyp5swiggrcg8bbgsy9626-python3.12-symbolic-12.17.0 \
  /nix/store/mlwrhyphka66nir1nk98yzi8yya0zspl-python3.12-symbolic-12.17.0-dist \
  /nix/store/js3hs8vfw7gdx41bg1wxsvkihdiq57an-python3.13-symbolic-12.17.0 \
  /nix/store/8xixxyhjgnjf73vriqxdklib0dmikgig-python3.13-symbolic-12.17.0-dist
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
### `x86_64-darwin` (sandbox = relaxed)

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
### `aarch64-darwin` (sandbox = relaxed)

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
