From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcdreforged: 2.16.2 -> 2.16.3
Date: Wed, 11 Nov 2026 10:53:50 +0000
Message-ID: <586530.c6793897906@nixpkgs.nixlore.dev>
In-Reply-To: <586530@nixpkgs.nixlore.dev>
References: <586530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586530#issuecomment-6793897906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586530`
Commit: [`54d31994600dcc9c95c5b79da7e40ee6ac6435a2`](https://github.com/NixOS/nixpkgs/commit/54d31994600dcc9c95c5b79da7e40ee6ac6435a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54d31994600dcc9c95c5b79da7e40ee6ac6435a2..pull/586530/head))
Merge: [`9a7c9b7d7c3039ff7db906f353421374dbeab4b9`](https://github.com/NixOS/nixpkgs/commit/9a7c9b7d7c3039ff7db906f353421374dbeab4b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006157927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljhf6avgx2yvxmszgq16k98cr69rqw1y-python3.13-mcdreforged-2.16.3-dist \
  /nix/store/a238vnagapzq67mj8dh50q6hd256wcg2-python3.14-mcdreforged-2.16.3 \
  /nix/store/1r8715acafgfnl6cx08rfv2261ygv4mj-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/jbx343m9inyykgrd6hnsng7dkyzhca99-python3.14-mcdreforged-2.16.3 \
  /nix/store/nf9am24zxcm600lr4328mxwqv4dr23qd-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/93r37946ysm8jx9r4nzz5648cczj8vcc-python3.13-mcdreforged-2.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwk9q2gwj6gwdpjv2mw08pblisjjsb3g-python3.14-mcdreforged-2.16.3 \
  /nix/store/1gaamwn2ca8s7rx9znqal303qx38fj41-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/r0hc8l5lml5yb3vqsmr5m7f0pk4ch7nx-python3.13-mcdreforged-2.16.3 \
  /nix/store/3a91jnvr60fqicq5c4mnsyv0ijch9b6r-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/05bs1ndhsfkr2d7gbyv823rv2rl034qa-python3.13-mcdreforged-2.16.3-dist \
  /nix/store/2ilg8vzicmc90lf8w2dxkwfj6nlm7m7f-python3.14-mcdreforged-2.16.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vqkvpxjis9f70h48swp8scnwhkw22y7-python3.13-mcdreforged-2.16.3-dist \
  /nix/store/km6lppv0ish2mw27b08kyri2npyq1jg8-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/k542y55qi24szrq872jayfdvxzjqnirc-python3.14-mcdreforged-2.16.3-dist \
  /nix/store/9vrnxsl57l4f6hg8l6wa9kgp6f913hwj-python3.14-mcdreforged-2.16.3 \
  /nix/store/xbvh8z4fjap903xvx3fk9287ca2ss0nl-python3.13-mcdreforged-2.16.3 \
  /nix/store/ixggyzc6wnf64s4x40ar1g3db0rs9vlj-python3.14-mcdreforged-2.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.mcdreforged
- mcdreforged
- python314Packages.mcdreforged

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mcdreforged
- python314Packages.mcdreforged
- python313Packages.mcdreforged

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- mcdreforged
- python313Packages.mcdreforged
- python314Packages.mcdreforged
