From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] copr-cli: init at 2.5
Date: Thu, 08 Oct 2026 23:44:15 +0000
Message-ID: <521630.c6071252565@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630#issuecomment-6071252565
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521630 --eval github --additional-package copr-cli --additional-package python3Packages.copr --additional-package python3Packages.koji`
Commit: [`f6e58118b26695834c4bb8704c4419f4366255cd`](https://github.com/NixOS/nixpkgs/commit/f6e58118b26695834c4bb8704c4419f4366255cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6e58118b26695834c4bb8704c4419f4366255cd..pull/521630/head))
Merge: [`60c3886c7a12d921f6888b53202a894a06e357fc`](https://github.com/NixOS/nixpkgs/commit/60c3886c7a12d921f6888b53202a894a06e357fc)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37859755904

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/jwpsc6r15a7qds1f31rigwqv1p6ngwqp-copr-cli-2.5 \
  /nix/store/w64i2lr4166h8c8kagi2p9ladcllnb7k-copr-cli-2.5-dist \
  /nix/store/v20rabjsls174cfbfcgs2jh1a4br70qn-python3.13-copr-2.6 \
  /nix/store/i6692fl4i3wl7a3znc5xv2j60vzyl09g-python3.13-copr-2.6-dist \
  /nix/store/n1wh8ppndvsp4yfzcfj918hp96snhhkf-python3.13-koji-1.36.0 \
  /nix/store/yc5lgcgjjx08g6xxp7m2jijyq0mgv32n-python3.13-koji-1.36.0-dist \
  /nix/store/1qanv5dv6i3yd3c3xgcy28hcd6zkhn9g-python3.14-copr-2.6 \
  /nix/store/rp9hq2blm3469nim63xrnwlq88jl8mdk-python3.14-copr-2.6-dist \
  /nix/store/kl8yb8wh78zdp667rvjgwff02xb2dwx0-python3.14-koji-1.36.0 \
  /nix/store/3jgdfpwi7vj1ynwkmamjhba9fw7ica66-python3.14-koji-1.36.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/295bgdin0gpc62vkjm6p0b9h9ka3g8pz-copr-cli-2.5 \
  /nix/store/mgzi949qk89c2snvr4nw1cy5zq939fvl-copr-cli-2.5-dist \
  /nix/store/xkdrzc1iy2p01nh70n2jbklgzhkmaqgy-python3.13-copr-2.6 \
  /nix/store/ypq72bfr4v5c86wy3rmg7r1iywjx99mc-python3.13-copr-2.6-dist \
  /nix/store/rihm574dp2im798cazznm7rl5pbr676b-python3.13-koji-1.36.0 \
  /nix/store/sayxsdb89rg9cqc21a3gv9j3ym9q3gh5-python3.13-koji-1.36.0-dist \
  /nix/store/rlxif17z05a097sc04fml5dnkr10rllq-python3.14-copr-2.6 \
  /nix/store/5dbz0b9rq4lbl3fck12wn1w7mxhlv761-python3.14-copr-2.6-dist \
  /nix/store/mh8ngihww5rkf10c1i3cpd6vswn14b43-python3.14-koji-1.36.0 \
  /nix/store/d1k9ldpjssrk2akjs9fy3g4d60r7801v-python3.14-koji-1.36.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521630-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/4cwlg09yzb8z9zlj8b5qbbd6ixsyp32d-copr-cli-2.5 \
  /nix/store/glgl3mpnzx438f8ji4md42zlxav8nzbj-copr-cli-2.5-dist \
  /nix/store/933p62p7f5im2nm1vpx7wpkw3nv7612n-python3.13-copr-2.6 \
  /nix/store/8sq9g8ry5yp17vglpswbnxmmnm0aly37-python3.13-copr-2.6-dist \
  /nix/store/v874pgqchsmw2lksd1ikyv6jiphdpfkq-python3.13-koji-1.36.0 \
  /nix/store/x7297759q9xf2wdlf8kyjr7py8s1znzv-python3.13-koji-1.36.0-dist \
  /nix/store/yllhbhsh84q1mglk3pji57n8klq9fzzq-python3.14-copr-2.6 \
  /nix/store/2sn5acda4da01l68m7rx40irvwy97a4g-python3.14-copr-2.6-dist \
  /nix/store/04fjig12j432nxp5qqcbdkikzvphx4cq-python3.14-koji-1.36.0 \
  /nix/store/hvs3026y6lyfrxnnl2aqzg3rw7fis07r-python3.14-koji-1.36.0-dist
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
