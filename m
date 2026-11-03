From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Tue, 03 Nov 2026 17:37:57 +0000
Message-ID: <576696.c6611117737@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6611117737
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 576696`
Commit: [`f775ddf71a5413d05e3bf04b0a13e2ae4dcc8712`](https://github.com/NixOS/nixpkgs/commit/f775ddf71a5413d05e3bf04b0a13e2ae4dcc8712) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f775ddf71a5413d05e3bf04b0a13e2ae4dcc8712..pull/576696/head))
Merge: [`b38ba9c37c20e25b5b97dd1c2ebbe0963441e2e6`](https://github.com/NixOS/nixpkgs/commit/b38ba9c37c20e25b5b97dd1c2ebbe0963441e2e6)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/41659929423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/z2cp49agfbsb0hra5w9867ndakxjvjjm-ibus-mozc-3.35.6354 \
  /nix/store/1i2v0vv38mrf3slqdzr3wjip741yhy08-bazel-9.3.1 \
  /nix/store/sqsp5rgyxaiy3mwn3swcx3ivid44j6gc-fcitx5-mozc-3.35.6354 \
  /nix/store/n5fj1rnw7wvibxg6cr8jq4vq4s2lcs7n-emacs-mozc-3.35.6354 \
  /nix/store/lda70rgpjvlab3g5xa8p0419l8q165jf-mozc-server-3.35.6354 \
  /nix/store/yx9laqxmm01hap8802a3gi53c1yyk10k-mozc-server-3.35.6354 \
  /nix/store/mjzqxs1n6bzqfhnw609lzndmycfp72hh-ibus-mozc-3.35.6354 \
  /nix/store/75swmb0f880bxfzpwz8s6w756vxcnlpr-fcitx5-mozc-3.35.6354
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/d8cksnkxir5l4bvbam6gk57amvdfxnld-bazel-9.3.1 \
  /nix/store/4k7ldvhnq3adlr3csrjpm7x9ins0hznh-mozc-server-3.35.6354 \
  /nix/store/9lrxrnv2aqqj9j3llarfxp1gxkw65grq-fcitx5-mozc-3.35.6354 \
  /nix/store/vrk3h5yr6kkp6clgfrfgyjk4cqm53y4f-emacs-mozc-3.35.6354 \
  /nix/store/jk8iak13dbiv2z58fdi2qqyvq1gihd35-mozc-server-3.35.6354 \
  /nix/store/8q0b0caknbw0vbhdpyf8qdnzdayqfvm6-ibus-mozc-3.35.6354 \
  /nix/store/f7qacb9k12djmrg4s2k2k2c03iqx50r7-fcitx5-mozc-3.35.6354 \
  /nix/store/3xk12v78y2sr08lh32n635aawfnnpiyj-ibus-mozc-3.35.6354
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- bazel_9
- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- emacs-mozc
- fcitx5-mozc-ut

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- bazel_9
- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- fcitx5-mozc-ut
- mozc
- mozc-ut
- emacs-mozc
- ibus-engines.mozc-ut
