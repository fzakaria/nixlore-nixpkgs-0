From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.b2sdk: 2.12.0 -> 2.13.6
Date: Thu, 22 Oct 2026 16:47:55 +0000
Message-ID: <564142.c6346190693@nixpkgs.nixlore.dev>
In-Reply-To: <564142@nixpkgs.nixlore.dev>
References: <564142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564142#issuecomment-6346190693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564142`
Commit: [`768aed7f88b81ebd74ed0a8ce4b4631c25c49839`](https://github.com/NixOS/nixpkgs/commit/768aed7f88b81ebd74ed0a8ce4b4631c25c49839) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/768aed7f88b81ebd74ed0a8ce4b4631c25c49839..pull/564142/head))
Merge: [`d46660bf47c97b53cb9589bbe7a1a7a6aa8652bf`](https://github.com/NixOS/nixpkgs/commit/d46660bf47c97b53cb9589bbe7a1a7a6aa8652bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39804789117/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y120z6qd3gz9ira8ab9alabzcgsfd8l4-homeassistant-test-backblaze_b2-2026.10.2 \
  /nix/store/gv8pjhdczch1bi9rsqib4hf2qvaq6d94-python3.14-b2sdk-2.13.0 \
  /nix/store/8y8igsqg9h9yb25847chncphxc0k25g0-deja-dup-50.2 \
  /nix/store/2b6240sjr655g4m1m1adqq0bclh6j5vr-duply-2.5.6 \
  /nix/store/8z6za8f6158iwrcc6jqr4h6kkzd2xk0k-python3.13-b2sdk-2.13.0-dist \
  /nix/store/8glwb3b0l4694n3z35k0xdj6r57rjbn0-duplicity-3.0.7 \
  /nix/store/8ikdfr5v77g2glfhgi6cz71hiha9y00m-duplicity-3.0.7-dist \
  /nix/store/7qyj10k4x4dx6m66r8wh6x0vjvjp3zpg-python3.13-b2sdk-2.13.0 \
  /nix/store/5my0z96kap02j3zpgx388xa8v5xrd3ba-python3.14-b2sdk-2.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nz64kfsk8zgdvj8nycpci66dsrym595y-python3.14-b2sdk-2.13.0-dist \
  /nix/store/0389grqxsy4939wsyxyw5w8dj2iggm07-duply-2.5.6 \
  /nix/store/63jdjc7hpv37414xaq12mh95v8xy4ynj-homeassistant-test-backblaze_b2-2026.10.2 \
  /nix/store/zr439k94zhhbbihkydy0n684h0vl4p75-python3.14-b2sdk-2.13.0 \
  /nix/store/gwqinahflv9pw2ql8glmja45vip4d5hx-deja-dup-50.2 \
  /nix/store/xqa5cc1x807aghclfghijyhmzlp38akl-python3.13-b2sdk-2.13.0 \
  /nix/store/sphb64xy56s18n629my30fg4jmxc308r-duplicity-3.0.7-dist \
  /nix/store/hdbk6z55v3qvzb8wkb6r2mgq7hxvsrrv-python3.13-b2sdk-2.13.0-dist \
  /nix/store/1wvsy8vlq2nj5v8ifi26qp68174s703c-duplicity-3.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ssni0ds9xy31adj4mscnlw4rchczmf2p-python3.14-b2sdk-2.13.0 \
  /nix/store/vhr8msyl7r0xd5ywn0bmmip4v80sdcar-python3.14-b2sdk-2.13.0-dist \
  /nix/store/6yfnkz75l4njrn72ggs5lzlxdxlh1zm1-duply-2.5.6 \
  /nix/store/v042x7cnyjsp5lc5hba9n8rkxnff2v5r-duplicity-3.0.7-dist \
  /nix/store/fnqs97ri3v7q54lxdy9rjb6q1wfvxk4d-python3.13-b2sdk-2.13.0 \
  /nix/store/w5zzq1gk2yqsx80np2cnwyqf2p71j4sj-duplicity-3.0.7 \
  /nix/store/kpw0msz3kq62kf45b86fzz4i1blyzb2d-python3.13-b2sdk-2.13.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- backblaze-b2

  :white_check_mark: 6 packages built:

- duplicity
- duply
- python314Packages.b2sdk
- deja-dup
- python313Packages.b2sdk
- tests.home-assistant-components.backblaze_b2

---
### `aarch64-linux`

  :x: 1 package failed to build:

- backblaze-b2

  :white_check_mark: 6 packages built:

- duplicity
- duply
- python314Packages.b2sdk
- python313Packages.b2sdk
- tests.home-assistant-components.backblaze_b2
- deja-dup

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- backblaze-b2

  :white_check_mark: 4 packages built:

- duplicity
- duply
- python313Packages.b2sdk
- python314Packages.b2sdk
