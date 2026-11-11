From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: 1.4.3 -> 1.4.4
Date: Wed, 11 Nov 2026 11:06:36 +0000
Message-ID: <586082.c6794160433@nixpkgs.nixlore.dev>
In-Reply-To: <586082@nixpkgs.nixlore.dev>
References: <586082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586082#issuecomment-6794160433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586082`
Commit: [`66136fc3f76e54f829da5d58f0763d6fea5f4a86`](https://github.com/NixOS/nixpkgs/commit/66136fc3f76e54f829da5d58f0763d6fea5f4a86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66136fc3f76e54f829da5d58f0763d6fea5f4a86..pull/586082/head))
Merge: [`c97a41a4beddbd8c8c481924f1bf1e34937b0aea`](https://github.com/NixOS/nixpkgs/commit/c97a41a4beddbd8c8c481924f1bf1e34937b0aea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006941719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8qxzkk1173yk06hsb6v0hqz2ixzs32g-exfatprogs-1.4.4-man \
  /nix/store/yn2ilwrj3123l9ibs2r1xwg9h9xrzk57-partitionmanager-26.08.3-devtools \
  /nix/store/rp29qqwqxzsg4qripa6j0lgvr3kfd8kd-kpmcore-26.08.3 \
  /nix/store/zbv02q431180dxpmxb7g2m7k9gddmsg3-kpmcore-26.08.3-devtools \
  /nix/store/k0k1330k570ch408bqnw2k3vzigclxcl-kpmcore-26.08.3-dev \
  /nix/store/r8h4svrnhq655nx09dc0a9lv6r9bhgx3-calamares-3.4.2-debug \
  /nix/store/6wil6mm0hjanrg65ygk91psfk6v37mb2-exfatprogs-1.4.4 \
  /nix/store/1mz3gr3wmbkqkpwhz39q96yjnvwlva2v-tparted-2025-11-02 \
  /nix/store/cxkjb0xyjzkq84v8bpr33ich62xprgbx-calamares-3.4.2-debug \
  /nix/store/dj6hx00ml0k8mbqrs0kc1hybgfrsqk2a-calamares-3.4.2 \
  /nix/store/b17i56h64pnrv0xwaajws4ms26qpzv26-gparted-1.8.1 \
  /nix/store/in71kyxsc22fhyz63zblnw0pmagnkk3b-partitionmanager-26.08.3 \
  /nix/store/ly18mhwsvp4sc2sbxi19casq9wh9a84x-partitionmanager-26.08.3-dev \
  /nix/store/7zc48gd7lb7222si9gnzcixirxpxqfpa-kpmcore-26.08.3-debug \
  /nix/store/75f48fswiq6hnsic2bwjg9hshgrhlyvi-partitionmanager-26.08.3-debug \
  /nix/store/wy1jrfakbgswvlh01g5c684qzv7fv5si-calamares-3.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmy4lkxy77fcfnzrhk06vc9b6fvjs8cv-partitionmanager-26.08.3-debug \
  /nix/store/fyagyf29wj3gj4vmwmyb4ps7711mkr63-partitionmanager-26.08.3 \
  /nix/store/9i4kwyks9s28d7ax3a397vr7s5cgf69v-tparted-2025-11-02 \
  /nix/store/3km5phccgwb6yrkn9jg9lyi4jr2g1x9f-calamares-3.4.2 \
  /nix/store/w3jskdzbbicd1fj7gzh3izplq0q3w20k-kpmcore-26.08.3 \
  /nix/store/yfw05lhndfnk4arp941abpd497g68jfr-kpmcore-26.08.3-debug \
  /nix/store/1lwjl73qiyvzkwb8jc5s43qsx9jjn99v-kpmcore-26.08.3-dev \
  /nix/store/nas0zj6kmspi00a8ardgl1iynanmxbci-partitionmanager-26.08.3-dev \
  /nix/store/hfmfqbc325frjydyaqr97clppcfy0559-calamares-3.4.2-debug \
  /nix/store/303r09nghzznawljmxfcq6zql3x970zc-gparted-1.8.1 \
  /nix/store/6gnbmgxlv21w9m54wz0psnj2wsmy91ww-calamares-3.4.2 \
  /nix/store/wwq1bkbngz613v065a0lpcr53q5w8m6w-calamares-3.4.2-debug \
  /nix/store/vm4n8pn2mxkikkd303b6qx22qvjbzaq0-exfatprogs-1.4.4 \
  /nix/store/amk36cxz5iwi3dh6jfhn4nvi3bpirbp2-exfatprogs-1.4.4-man \
  /nix/store/f47v6r568q7g9vpsi7ghp80c75a3qklm-kpmcore-26.08.3-devtools \
  /nix/store/mavp0mr4kq9i347gjaavhp5pp5ir1cl1-partitionmanager-26.08.3-devtools
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted
- calamares
- calamares-nixos

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted
- calamares
- calamares-nixos
