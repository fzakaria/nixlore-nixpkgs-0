From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fireworks-ai: 1.2.33 -> 1.2.36
Date: Sat, 21 Nov 2026 22:19:16 +0000
Message-ID: <591356.c7070098168@nixpkgs.nixlore.dev>
In-Reply-To: <591356@nixpkgs.nixlore.dev>
References: <591356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591356#issuecomment-7070098168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591356`
Commit: [`90e9c01fffc80f791ef9cd9269081fa1c5a62db7`](https://github.com/NixOS/nixpkgs/commit/90e9c01fffc80f791ef9cd9269081fa1c5a62db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90e9c01fffc80f791ef9cd9269081fa1c5a62db7..pull/591356/head))
Merge: [`5bf2e7c09ae68875025ba10d5facf2c015e2655a`](https://github.com/NixOS/nixpkgs/commit/5bf2e7c09ae68875025ba10d5facf2c015e2655a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955073356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhkr2b11z358vrngcq4z78565mdhz1q2-python3.14-langchain-fireworks-1.7.3-dist \
  /nix/store/3bylspr3z824bfirmj7b0im3dbrgrf81-python3.13-fireworks-ai-1.2.36 \
  /nix/store/nxnw0ysy5g5mdfy8fnshzvdnydvs3hj5-python3.13-fireworks-ai-1.2.36-dist \
  /nix/store/gaia9rdxdci7gs7cij7mp251s0gxpaq8-python3.14-fireworks-ai-1.2.36 \
  /nix/store/c9svn0l2l3cl118l8rb1zzr75zqpwmpn-python3.14-langchain-fireworks-1.7.3 \
  /nix/store/mk2sf10qmn9f890mpzzndqxx8cs2lbp4-python3.13-langchain-fireworks-1.7.3-dist \
  /nix/store/qkd1g427n11aayvkmhc98fwb6br7gmp7-python3.13-langchain-fireworks-1.7.3 \
  /nix/store/95fcfxrvnnk686z0a665rhgg0ip2fj6f-python3.14-fireworks-ai-1.2.36-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbff5jixvz1h9xlsd1s9h3gpy97xrb82-python3.13-langchain-fireworks-1.7.3 \
  /nix/store/gkqwvs9wj2r3xz2c8qra9cm6c0y257b3-python3.13-fireworks-ai-1.2.36-dist \
  /nix/store/lpps9kwm4vnd9rg7lmghk3nj3yqr33l6-python3.14-langchain-fireworks-1.7.3 \
  /nix/store/fb5rf0xy97s4fdps072czy57n5cmvaj5-python3.13-langchain-fireworks-1.7.3-dist \
  /nix/store/528c1d9ypzh0vdrcva9z5mmyh1a9i38a-python3.14-fireworks-ai-1.2.36 \
  /nix/store/fg5ng4gm44hk0c8d4yp8r9gdywpmjja8-python3.14-langchain-fireworks-1.7.3-dist \
  /nix/store/qjikrqipn02psvpasvg7vjy1160516dc-python3.13-fireworks-ai-1.2.36 \
  /nix/store/hkva3na4a4ijz8shwsnrq9256gq4hkjx-python3.14-fireworks-ai-1.2.36-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13piwsrdqiqrahh59da7ylaxqkmr62z0-python3.13-langchain-fireworks-1.7.3-dist \
  /nix/store/8adcvajcdfq90mmrv34m3znw8zvppasz-python3.14-fireworks-ai-1.2.36 \
  /nix/store/zk1k702f4xvv481r4kc701iwnklbddl4-python3.13-fireworks-ai-1.2.36-dist \
  /nix/store/h3ig6pgcap8zhkmqkhyxyhwamkswhg5d-python3.14-fireworks-ai-1.2.36-dist \
  /nix/store/dy1nvy61iigiv73m5cr06yr56xq35v78-python3.14-langchain-fireworks-1.7.3-dist \
  /nix/store/m8qrxwcw1fp8bkyv0425h34c3634x1s8-python3.14-langchain-fireworks-1.7.3 \
  /nix/store/yfz05pafk0i3wpsz2l0i6wl2g2argv6g-python3.13-langchain-fireworks-1.7.3 \
  /nix/store/43z885adj1ijcqs7y1fbwnjrkg6znb2n-python3.13-fireworks-ai-1.2.36
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
