From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] copr-cli: init at 2.5
Date: Fri, 09 Oct 2026 08:19:08 +0000
Message-ID: <521630.c6077191401@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630#issuecomment-6077191401
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521630 --eval github --additional-package copr-cli --additional-package python3Packages.copr --additional-package python3Packages.koji`
Commit: [`a51bd51620d62399071133707bb6d6473d807bfa`](https://github.com/NixOS/nixpkgs/commit/a51bd51620d62399071133707bb6d6473d807bfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a51bd51620d62399071133707bb6d6473d807bfa..pull/521630/head))
Merge: [`b35f8424b27594ddc191a2d3ba140c11ba9e1c12`](https://github.com/NixOS/nixpkgs/commit/b35f8424b27594ddc191a2d3ba140c11ba9e1c12)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37898302545

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/sn9mgn9np0xmqhxcsffri5kagawzkck9-copr-cli-2.5 \
  /nix/store/h5g2fnx83304938n1xvzyh9gnm4n0sz2-copr-cli-2.5-dist \
  /nix/store/v20rabjsls174cfbfcgs2jh1a4br70qn-python3.13-copr-2.6 \
  /nix/store/i6692fl4i3wl7a3znc5xv2j60vzyl09g-python3.13-copr-2.6-dist \
  /nix/store/9cal1iqs514vb270rwmvqkp0s48cgh1v-python3.13-koji-1.36.0 \
  /nix/store/p01qf7v0m0vv9zm47bxbl1c1ql8xk20g-python3.13-koji-1.36.0-dist \
  /nix/store/1qanv5dv6i3yd3c3xgcy28hcd6zkhn9g-python3.14-copr-2.6 \
  /nix/store/rp9hq2blm3469nim63xrnwlq88jl8mdk-python3.14-copr-2.6-dist \
  /nix/store/9w3vwivsy1wdkgd0fmgnjykdwyhn9cg1-python3.14-koji-1.36.0 \
  /nix/store/nw1xgkz3fqxl94vz0za3i06gg6jr6slr-python3.14-koji-1.36.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/5clfdid7jkyjcsavmv0m4ax8sbkzq3gw-copr-cli-2.5 \
  /nix/store/f024f3vkv7nd2zhxhcrdlyidawx93akx-copr-cli-2.5-dist \
  /nix/store/xkdrzc1iy2p01nh70n2jbklgzhkmaqgy-python3.13-copr-2.6 \
  /nix/store/ypq72bfr4v5c86wy3rmg7r1iywjx99mc-python3.13-copr-2.6-dist \
  /nix/store/3b5g1m6dql439nsnkiy7znx1ks2a7nqb-python3.13-koji-1.36.0 \
  /nix/store/97n9gakxdignlw21h7i4kxl5bnd10hcq-python3.13-koji-1.36.0-dist \
  /nix/store/rlxif17z05a097sc04fml5dnkr10rllq-python3.14-copr-2.6 \
  /nix/store/5dbz0b9rq4lbl3fck12wn1w7mxhlv761-python3.14-copr-2.6-dist \
  /nix/store/9ggd44zzfmc73rymrjsli7l27gwl2sfr-python3.14-koji-1.36.0 \
  /nix/store/h1r88va10nyy7iiv4j1966m3racms7bp-python3.14-koji-1.36.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/f4n76vyzvxw5lghlgniqsfiqmn07x1yr-copr-cli-2.5 \
  /nix/store/vynkyk12silzcxgpjkjz1aj957ns20gj-copr-cli-2.5-dist \
  /nix/store/933p62p7f5im2nm1vpx7wpkw3nv7612n-python3.13-copr-2.6 \
  /nix/store/8sq9g8ry5yp17vglpswbnxmmnm0aly37-python3.13-copr-2.6-dist \
  /nix/store/g9ny4w4wi0jbpbch4c6p71ln1xik1g0z-python3.13-koji-1.36.0 \
  /nix/store/xcm97m7hlb4y72gfi8x0vfis5jmhx8z9-python3.13-koji-1.36.0-dist \
  /nix/store/yllhbhsh84q1mglk3pji57n8klq9fzzq-python3.14-copr-2.6 \
  /nix/store/2sn5acda4da01l68m7rx40irvwy97a4g-python3.14-copr-2.6-dist \
  /nix/store/z39w4h49wp49km0278ccrllsj85pnqiv-python3.14-koji-1.36.0 \
  /nix/store/bbw1x5j3395k88x1jjdsq0j7yfnk7fdn-python3.14-koji-1.36.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python3Packages.copr (python314Packages.copr)
- python3Packages.copr.dist (python314Packages.copr.dist)
- python3Packages.koji (python314Packages.koji)
- python3Packages.koji.dist (python314Packages.koji.dist)

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python3Packages.copr (python314Packages.copr)
- python3Packages.copr.dist (python314Packages.copr.dist)
- python3Packages.koji (python314Packages.koji)
- python3Packages.koji.dist (python314Packages.koji.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- copr-cli
- copr-cli.dist
- python313Packages.copr
- python313Packages.copr.dist
- python313Packages.koji
- python313Packages.koji.dist
- python3Packages.copr (python314Packages.copr)
- python3Packages.copr.dist (python314Packages.copr.dist)
- python3Packages.koji (python314Packages.koji)
- python3Packages.koji.dist (python314Packages.koji.dist)
