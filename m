From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.17.0 -> 1.17.1
Date: Sat, 05 Dec 2026 08:17:50 +0000
Message-ID: <597839.c7434772985@nixpkgs.nixlore.dev>
In-Reply-To: <597839@nixpkgs.nixlore.dev>
References: <597839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597839#issuecomment-7434772985
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 597839 --tests`
Commit: [`00632aefdf65c7dbe5e42c7a0519dc5a59b48655`](https://github.com/NixOS/nixpkgs/commit/00632aefdf65c7dbe5e42c7a0519dc5a59b48655) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00632aefdf65c7dbe5e42c7a0519dc5a59b48655..pull/597839/head))
Merge: [`e8ee984f2f7cad1f7152e1327e01c99434e34b3f`](https://github.com/NixOS/nixpkgs/commit/e8ee984f2f7cad1f7152e1327e01c99434e34b3f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47497786925/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kd8gzz36kapla6mq6z1rq2yss855mij4-nix-update-1.17.1 \
  /nix/store/wcim9mxyv1is0x51zwwcsrz4v69prq0m-nix-update-1.17.1-dist \
  /nix/store/nwipqq7jwxpl9xvk4r0bwp80ahj410a1-nix-update-1.17.1 \
  /nix/store/11zhiadg4bvypgcwnljmrz4waj1g1q86-nix-update-1.17.1 \
  /nix/store/5v4vdvhkmc0vrvd6dpg7fl69b0lyny0v-nix-update-1.17.1 \
  /nix/store/msvz0rc3mgbs6z2ij3shzv3xp98nigkh-mdbook-graphviz-0.3.1 \
  /nix/store/lz48idlrmchag436ix8qnf1af29kv1gm-nix-update-1.17.1-dist \
  /nix/store/xf4df3nfl3ynsx525givk64w2w1b476y-nix-update-1.17.1-dist \
  /nix/store/i8pf5d25lvgn0bgm2q62lmrzrggxzldq-nix-update-1.17.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d0hvzknnc7q9l2ciq8h6n34yaz3y3jsy-nix-update-1.17.1-dist \
  /nix/store/z4hmq7izw6cd3a2ba2kr20y6szhbz7bj-nix-update-1.17.1-dist \
  /nix/store/1lj3kgbphvchccgybx8g6gxnpb5a4dps-nix-update-1.17.1 \
  /nix/store/9bamaz1zn54acli2v6qcr5pfwmwyi78r-mdbook-graphviz-0.3.1 \
  /nix/store/50ffx37fhksdvarj1plpffil9dac41id-nix-update-1.17.1-dist \
  /nix/store/3i91q2pbyhvmdh79nycy8jd13ki8qhp1-nix-update-1.17.1-dist \
  /nix/store/3x9lbvmcc96qd9j2ykvwkin40097d1pw-nix-update-1.17.1 \
  /nix/store/r2agihv2s30yl8m1dh9nxxxncvw04553-nix-update-1.17.1 \
  /nix/store/d1jy53z4ss1yv1s2rlamxi0cnrkcrawv-nix-update-1.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w6mmnd2361chx1vp2d7hyqk666xrlbqz-nix-update-1.17.1 \
  /nix/store/rl99iql2lvn5qnkp3q0f9whp7ah74v1a-nix-update-1.17.1-dist \
  /nix/store/p30v8z8fk63gd6qbrvnhdp9qx2nqx4ba-nix-update-1.17.1-dist \
  /nix/store/1kghr0lx105ng9213l7dcik88dkw2549-nix-update-1.17.1 \
  /nix/store/jvcxy7i653mzd5p1cw2aiwm4w413qqqd-mdbook-graphviz-0.3.1 \
  /nix/store/m0c3cxpzpka7ms535zk75gxdzqj1rv4l-nix-update-1.17.1 \
  /nix/store/sgijvknssc9xfzhrjmcjnmradhfj3diz-nix-update-1.17.1 \
  /nix/store/z0yvy6g3jq30jmdsl79ayifxhj6b7lsv-nix-update-1.17.1-dist \
  /nix/store/6wfw8nx6x8ha3q24pxcqfs88kccz533m-nix-update-1.17.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_96.nix-update
- nix-update
- mdbook-graphviz

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_96.nix-update
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.latest.nix-update)
- nix-update
- mdbook-graphviz

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- mdbook-graphviz
- nix-update
