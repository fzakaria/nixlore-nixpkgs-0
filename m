From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 26-05-5-1 -> 26-05-6-1
Date: Wed, 11 Nov 2026 10:51:56 +0000
Message-ID: <586436.c6793861347@nixpkgs.nixlore.dev>
In-Reply-To: <586436@nixpkgs.nixlore.dev>
References: <586436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586436#issuecomment-6793861347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586436`
Commit: [`2c53e54fc9da2dfc543e83e30ca9e5a46cb117dc`](https://github.com/NixOS/nixpkgs/commit/2c53e54fc9da2dfc543e83e30ca9e5a46cb117dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c53e54fc9da2dfc543e83e30ca9e5a46cb117dc..pull/586436/head))
Merge: [`c63c12107e523f8a4448f8e52f3a4435480ad47a`](https://github.com/NixOS/nixpkgs/commit/c63c12107e523f8a4448f8e52f3a4435480ad47a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005875769/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfsk4gzgm0syhd64fj01wzpp1vk51s9n-python3.14-pyslurm-25.11.2-unstable-2026-11-02-dist \
  /nix/store/xfvibg93sdbrpkck70zrkj6widdnbajm-python3.13-pyslurm-25.11.2-unstable-2026-11-02 \
  /nix/store/2x5har67fjk1rj6qfkb1fdgl7qzv0bin-slurm-spank-stunnel-0.2.2 \
  /nix/store/xyjy1zjiig5fbglabqscrjiq8angi6r0-python3.14-pyslurm-25.11.2-unstable-2026-11-02 \
  /nix/store/l0fzm9k0lksc6wp5g2yid7rxzb0yb2fq-slurm-26-05-6-1 \
  /nix/store/v960bhg4alwf6m1za1niq1rav13gxs2n-slurm-26-05-6-1-dev \
  /nix/store/myj3zsnzmn52ccnj6v9nszrpgcjnvhzr-nix-scheduler-hook-0.11.0 \
  /nix/store/0sdm0lkahr5h7d941lsfizr10qwnbpsj-slurm-spank-x11-0.2.5 \
  /nix/store/5mx36ia3zpjf68yd057pcbmkzr13hr9n-python3.13-pyslurm-25.11.2-unstable-2026-11-02-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czb4ig6j92zjza0i6686jya2n8939n2z-python3.13-pyslurm-25.11.2-unstable-2026-11-02-dist \
  /nix/store/gpza4g2zkdjkbddncm2l33p5dpbk3gi6-nix-scheduler-hook-0.11.0 \
  /nix/store/az5krwd3khm35a4ms0fhy09z6y5lb7vi-python3.13-pyslurm-25.11.2-unstable-2026-11-02 \
  /nix/store/xkdnlilpcxkfwhd55pq4xpk6445v3xfl-python3.14-pyslurm-25.11.2-unstable-2026-11-02-dist \
  /nix/store/1k4rdjkvpny80landwiyq2f7vh445vni-slurm-spank-x11-0.2.5 \
  /nix/store/ggyiq1vdfyr2kc9n69l239ldqkkkdyij-slurm-26-05-6-1-dev \
  /nix/store/x3dppm51gk0rc0llbn0nbwq0whakzf2v-slurm-26-05-6-1 \
  /nix/store/l4j0k52jp5l4r6mq9xmjz71skwrzhksw-slurm-spank-stunnel-0.2.2 \
  /nix/store/jhq9r0xlk7yy5b7577aczn22mm3i4xl8-python3.14-pyslurm-25.11.2-unstable-2026-11-02
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python314Packages.pyslurm
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- python313Packages.pyslurm
- nix-scheduler-hook

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python314Packages.pyslurm
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- python313Packages.pyslurm
- nix-scheduler-hook
