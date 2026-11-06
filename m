From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20261020.0 -> 0.20261105.0
Date: Fri, 06 Nov 2026 01:12:21 +0000
Message-ID: <583804.c6673938558@nixpkgs.nixlore.dev>
In-Reply-To: <583804@nixpkgs.nixlore.dev>
References: <583804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583804#issuecomment-6673938558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583804`
Commit: [`4f097a111d36a93771db1267d8e86cc7d1e9db41`](https://github.com/NixOS/nixpkgs/commit/4f097a111d36a93771db1267d8e86cc7d1e9db41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f097a111d36a93771db1267d8e86cc7d1e9db41..pull/583804/head))
Merge: [`040a3f59df91a7b8135e8d7a51ac995188360b3e`](https://github.com/NixOS/nixpkgs/commit/040a3f59df91a7b8135e8d7a51ac995188360b3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140138792/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6grbq8d3lclchpz89f3n6fnrmrl1j66s-boringssl-0.20261105.0-dev \
  /nix/store/yn0gk5jk8685g10qiwfx85jp5jvw18gj-janus-gateway-1.4.3 \
  /nix/store/zyk7267rmw2vx22rz4qc1chqw2ywam49-janus-gateway-1.4.3-dev \
  /nix/store/lmgad8h9n8w16z61mhzibgv1j758d6di-ustreamer-6.67 \
  /nix/store/7k1xi0sdxpv98dgcslvwlqwdhkc7adsp-ustreamer-6.67 \
  /nix/store/nfjl5g701mzxarimnzxgwilb67hql5pa-janus-gateway-1.4.3-man \
  /nix/store/39ircrwyris9dh7wdkyc8m6g9my2s5ca-boringssl-0.20261105.0-bin \
  /nix/store/0qlzx81s9kjacsc9arm696784cfjiwai-boringssl-0.20261105.0 \
  /nix/store/i5qxalbg5263nlird1j9arim082mnnpy-janus-gateway-1.4.3-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gh2qrg5x4pbqmrjqdn1a50qw2pj0q7j-ustreamer-6.67 \
  /nix/store/z61qwjn23jkdhr1vc71l95w3fmry7j4r-boringssl-0.20261105.0 \
  /nix/store/c8f3fi3yg4iayd65rrw880w8wwmk7s6h-janus-gateway-1.4.3-dev \
  /nix/store/lf9wzj8ga7zjbcvmgkqg3if6nb494xmb-janus-gateway-1.4.3-man \
  /nix/store/5vkj52l15siwf71912z3zb8nzji3n0yv-boringssl-0.20261105.0-dev \
  /nix/store/pcn167pxs9lyjmkwlaqs6cq2m996nchl-boringssl-0.20261105.0-bin \
  /nix/store/71ias42a8sman3685g5pg8rdx7bs4c0a-janus-gateway-1.4.3 \
  /nix/store/213rpqrk6qj8wk73600b2fyiwm3kgnb2-janus-gateway-1.4.3-doc \
  /nix/store/zh110l96ahkgfp5d73kzylwqlh7v0wzb-ustreamer-6.67
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sji641b8gy3wagsmx8hnysc2f7gr0d1-boringssl-0.20261105.0-bin \
  /nix/store/4x5x1rcrkhmnrwigali794pf8lgk56js-boringssl-0.20261105.0 \
  /nix/store/vf7f7jnfma3jsaw60jaip80pm8cpiijh-boringssl-0.20261105.0-dev
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mautrix-signal
- libsignal-ffi
- trusttunnel-endpoint
- signal-desktop

  :white_check_mark: 4 packages built:

- boringssl
- janus-gateway
- ustreamer (python314Packages.ustreamer)
- python313Packages.ustreamer

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- libsignal-ffi
- mautrix-signal
- trusttunnel-endpoint
- signal-desktop

  :white_check_mark: 4 packages built:

- boringssl
- janus-gateway
- ustreamer (python314Packages.ustreamer)
- python313Packages.ustreamer

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- libsignal-ffi
- mautrix-signal
- signal-desktop
- trusttunnel-endpoint

  :white_check_mark: 1 package built:

- boringssl
