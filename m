From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coqpit: 0.2.5 -> 0.2.6
Date: Mon, 30 Nov 2026 00:03:15 +0000
Message-ID: <595202.c7264928844@nixpkgs.nixlore.dev>
In-Reply-To: <595202@nixpkgs.nixlore.dev>
References: <595202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595202#issuecomment-7264928844
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595202`
Commit: [`504d29203af45068da8dd6dead56244f079b44ec`](https://github.com/NixOS/nixpkgs/commit/504d29203af45068da8dd6dead56244f079b44ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/504d29203af45068da8dd6dead56244f079b44ec..pull/595202/head))
Merge: [`c0042913d06e9238946589db6b34e997d3419d29`](https://github.com/NixOS/nixpkgs/commit/c0042913d06e9238946589db6b34e997d3419d29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325984081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjl752yrg1q5rwwmnilgq2gkpl6jdk1n-python3.14-coqui-tts-trainer-0.3.2 \
  /nix/store/ib9jd6m8a6vf3jz1vzw7zchgx55525i6-python3.14-coqpit-config-0.2.6 \
  /nix/store/j6yb8wp0l1cfwkn9ckkyg8l3f04l5zy1-python3.14-coqpit-config-0.2.6-dist \
  /nix/store/ffil2jvrlwznrad9025jlf7f3khyqr5v-python3.13-coqpit-config-0.2.6-dist \
  /nix/store/sbs5lvd5rnmkg3kighmgm3j059hz63dv-python3.14-coqui-tts-trainer-0.3.2-dist \
  /nix/store/ihi8dk4m002hczk4kl6lscfpmg001amr-python3.13-coqui-tts-trainer-0.3.2 \
  /nix/store/zhxx9cxh84dxr5skz0l7f6k3xw9x31j9-python3.13-coqui-tts-trainer-0.3.2-dist \
  /nix/store/spky1fnhvkdfh95al7qg26amhfmr4y36-python3.13-coqpit-config-0.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2qxva2bpz2dib8hz2h848gv0hxhyjzn-python3.13-coqui-tts-trainer-0.3.2 \
  /nix/store/blgfvx1v3zi3wdm6k4ldvh3y66fx3bzr-python3.14-coqpit-config-0.2.6 \
  /nix/store/ii6c288c28qg9szx1n2kjn9hj6y0hv69-python3.13-coqpit-config-0.2.6 \
  /nix/store/wz0da8faz3hwakf0p2awsqch23pl4hjf-python3.13-coqui-tts-trainer-0.3.2-dist \
  /nix/store/6q5zhd7bl2hcl27igsxpb4808fhs59qi-python3.14-coqui-tts-trainer-0.3.2-dist \
  /nix/store/slxjzyzrzwkc4fmm60p1h0aw0shwy1gl-python3.13-coqpit-config-0.2.6-dist \
  /nix/store/splafsnj3190c75zpj057sbjr8hpbj9q-python3.14-coqui-tts-trainer-0.3.2 \
  /nix/store/dc3h6vacx8384q2k8i7y04jif3fkf4z0-python3.14-coqpit-config-0.2.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15g9izh42zldkg3dfskd6qbr195708nh-python3.14-coqui-tts-trainer-0.3.2-dist \
  /nix/store/k0k0yl6a3xf155vvkxp6gd6xw5g3kcw0-python3.13-coqpit-config-0.2.6 \
  /nix/store/7yqwixi7m3kgpdw8ydaf0c8xqn0z83r0-python3.13-coqpit-config-0.2.6-dist \
  /nix/store/8zyvd9d08vs6qw3m249m8r9b9dkq8ia5-python3.14-coqpit-config-0.2.6 \
  /nix/store/jpcgy4cla2qwq3jg2jd55k11zd4jlxk4-python3.14-coqpit-config-0.2.6-dist \
  /nix/store/pwwwhzr00va70f1wx6f2a3szj95204yx-python3.14-coqui-tts-trainer-0.3.2 \
  /nix/store/vjbi1n1r29pgd703bcp4mb80p664331s-python3.13-coqui-tts-trainer-0.3.2-dist \
  /nix/store/lmx2xyb3glk5xfw93cs2pp5y4bbfqw0g-python3.13-coqui-tts-trainer-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.coqpit
- python313Packages.coqpit
- python314Packages.trainer
- python313Packages.trainer

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.coqpit
- python313Packages.coqpit
- python314Packages.trainer
- python313Packages.trainer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.coqpit
- python313Packages.trainer
- python314Packages.coqpit
- python314Packages.trainer
