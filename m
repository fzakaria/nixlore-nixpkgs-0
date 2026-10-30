From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 6.5.4 -> 6.5.5
Date: Fri, 30 Oct 2026 05:32:05 +0000
Message-ID: <580409.c6515772385@nixpkgs.nixlore.dev>
In-Reply-To: <580409@nixpkgs.nixlore.dev>
References: <580409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580409#issuecomment-6515772385
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580409`
Commit: [`2ddb30592a6050cacd21143a6ae8c109f6b68eca`](https://github.com/NixOS/nixpkgs/commit/2ddb30592a6050cacd21143a6ae8c109f6b68eca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ddb30592a6050cacd21143a6ae8c109f6b68eca..pull/580409/head))
Merge: [`93bb3359a92899bbd977f300eb19e8b58a3f4108`](https://github.com/NixOS/nixpkgs/commit/93bb3359a92899bbd977f300eb19e8b58a3f4108)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007952779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6h485zh3b308580y6pylhfcrbg959nr-xpra-6.5.5 \
  /nix/store/kj3md93xziqxmh7azhfj49jj6dbcd0fc-xpra-6.5.5 \
  /nix/store/0ldbrici3sccsc4iaial310apkbd7hc9-xpra-6.5.5-dist \
  /nix/store/569gpirfdav5aq52lamydvhr8k1c4pf9-x11docker-7.8.0 \
  /nix/store/h9y6bd85k274sddwdijfmxb45yd9sqnf-xpra-6.5.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vcfl74jfmg7b29rmc0zxbaf46xjb7b0b-xpra-6.5.5 \
  /nix/store/dlpzq9kwrh7598k3q7mgilpslbjank75-x11docker-7.8.0 \
  /nix/store/4m1zk77k8xfygsqqa20qpylags3h31n2-xpra-6.5.5 \
  /nix/store/5lxi9kgx98ym45ai6sf3p0jqmp6dqswx-xpra-6.5.5-dist \
  /nix/store/f7mal1cqiklp29q3hlna1kz7k10777wg-xpra-6.5.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- xpra
- x11docker
- xpraWithNvenc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- xpra
- x11docker
- xpraWithNvenc
