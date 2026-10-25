From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: 7.5 -> 7.9
Date: Sun, 25 Oct 2026 04:38:06 +0000
Message-ID: <532317.c6393515603@nixpkgs.nixlore.dev>
In-Reply-To: <532317@nixpkgs.nixlore.dev>
References: <532317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532317#issuecomment-6393515603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 532317`
Commit: [`ad1671b174898634296fc922902e3c8106fd537b`](https://github.com/NixOS/nixpkgs/commit/ad1671b174898634296fc922902e3c8106fd537b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad1671b174898634296fc922902e3c8106fd537b..pull/532317/head))
Merge: [`aba3bf8a29fd55d2b129fa6625724696b1f1884f`](https://github.com/NixOS/nixpkgs/commit/aba3bf8a29fd55d2b129fa6625724696b1f1884f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162110475/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg8cy7ib425v8z1x1w5a4z5lw55i6m4z-sssd-2.13.1-debug \
  /nix/store/n57rvlz7lzk4k5ih6z71ybn6xb6x6i71-freeipa-4.13.1 \
  /nix/store/5spifby9yx3l4vnr5mzgzg8lm6vk3jfl-cifs-utils-7.9-dev \
  /nix/store/bqln40pz8dc076wvbf71z10z23168myc-rmount-1.1.0 \
  /nix/store/0cvsa1cvvlg1h1gn28ijy0gz9azpgr1c-cifs-utils-7.9 \
  /nix/store/ryxfgafyrbkiydn3zj9s5dfrmklzr4jf-python3.14-sss-2.13.1 \
  /nix/store/8cfa7g2dzrdvdiic3djhjqhvs4fllprb-roon-server-2.73.1700 \
  /nix/store/k0al2yxl83ziy91xjjybiqsnaw4rg6y5-cifs-utils-7.9-bin \
  /nix/store/rx4z0rvqqdja0jd8ggqxrc4b2i7xxj6c-sssd-2.13.1-dev \
  /nix/store/2a1i7ijv82wfwnpbk6js3j2nyzyjb030-python3.13-sss-2.13.1 \
  /nix/store/9m98vbva7dvmdafhl3nhd1vh95cs59rn-autofs-5.1.9 \
  /nix/store/xfh4g3zgq38s3z5xr4ar0zqz7lh0hzax-cifs-utils-7.9-man \
  /nix/store/abkrpiq8d12da6kq860l1c9g20kg0wv0-sssd-2.13.1-man \
  /nix/store/9ys5212prcm36x1i81x0x6s2k5mjanbn-sssd-2.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6zwzpgbfvii023vzdnf67g993qpp31h1-cifs-utils-7.9-bin \
  /nix/store/9h0ypc1rxh543ms74mb41lricwax05aq-autofs-5.1.9 \
  /nix/store/dlaq9ii3q972c8chfi0dprkdgwwza9a7-sssd-2.13.1-dev \
  /nix/store/xh84fn9b75rl3hql8rciykry46rmg4w0-rmount-1.1.0 \
  /nix/store/aknkda06bbnb4540ihkqm7rl0zfk20w3-cifs-utils-7.9-dev \
  /nix/store/01samb9j9gnzki1g2i4lvlh2wp1ma1zi-python3.14-sss-2.13.1 \
  /nix/store/1rs99kalskb0s3flkx27csns23lgpybb-sssd-2.13.1-man \
  /nix/store/x6s2my0vq6gpmaz78jpv95iidc4cv77g-freeipa-4.13.1 \
  /nix/store/pvifzhfml7lc6350vhp68yrb0lbl1bfw-cifs-utils-7.9 \
  /nix/store/lcsm0hjfjn5npvz717s0094m3v9nipg7-python3.13-sss-2.13.1 \
  /nix/store/8asc5n4m8s296crs45xw8h03v1jmclqy-sssd-2.13.1 \
  /nix/store/cl97ry097jlg4vh7vmsyl4lkdip1sw2i-cifs-utils-7.9-man \
  /nix/store/h1x5rmqg1bcva80y0y6w1fsqsahfj592-sssd-2.13.1-debug
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- cifs-utils
- autofs5
- python314Packages.sss
- python313Packages.sss
- freeipa
- sssd
- rmount
- roon-server

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cifs-utils
- python313Packages.sss
- autofs5
- python314Packages.sss
- sssd
- freeipa
- rmount
