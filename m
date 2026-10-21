From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stackit-objectstorage: 1.6.0 -> 1.8.0
Date: Wed, 21 Oct 2026 23:04:13 +0000
Message-ID: <568035.c6328513169@nixpkgs.nixlore.dev>
In-Reply-To: <568035@nixpkgs.nixlore.dev>
References: <568035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568035#issuecomment-6328513169
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568035`
Commit: [`458fe8a69670e2865b639bb15e4381e3579af93a`](https://github.com/NixOS/nixpkgs/commit/458fe8a69670e2865b639bb15e4381e3579af93a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/458fe8a69670e2865b639bb15e4381e3579af93a..pull/568035/head))
Merge: [`02b2b189c39793243ca1a086b44ee6532c2e5c17`](https://github.com/NixOS/nixpkgs/commit/02b2b189c39793243ca1a086b44ee6532c2e5c17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39682700767/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8gwaavdzkzqbnj8j7q8ggm6j6s3vlcw-python3.14-stackit-objectstorage-1.7.0 \
  /nix/store/1r0k0x30h6yyifwmdxgk7zyg7fgjyf73-prowler-5.45.0 \
  /nix/store/3f2zz1ij1w87pbh66k0dgjhk6pm0hfaz-python3.13-stackit-objectstorage-1.7.0 \
  /nix/store/c8hg39k90p75q3796nzazmvdf3919h10-python3.13-stackit-objectstorage-1.7.0-dist \
  /nix/store/n64mkgwfvxxqnj89k0p5sld1w73bydih-python3.14-stackit-objectstorage-1.7.0-dist \
  /nix/store/yw2ayzxy3yk5pm4hp25ddxbr37f960xl-prowler-5.45.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50bc2hvndj7rpzz6aq41v1xwn11k4knb-python3.14-stackit-objectstorage-1.7.0 \
  /nix/store/fz22x5hz4gdvdz6fvpa5j2r08dn5avdk-python3.13-stackit-objectstorage-1.7.0 \
  /nix/store/yh0jdyrlndqd2l0gq7x75fi751w15bwx-python3.14-stackit-objectstorage-1.7.0-dist \
  /nix/store/wf4g6xmddgkpdmryz4l20n1csym347b0-prowler-5.45.0-dist \
  /nix/store/2s2z2xfkvwhl0llv2pwvqpn84qkyhrnw-prowler-5.45.0 \
  /nix/store/1492821n10q00h9bds16j2gvmmhkxpsq-python3.13-stackit-objectstorage-1.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jldwvhgswll7m8q1jyb8sa44pzlf3yg3-python3.14-stackit-objectstorage-1.7.0 \
  /nix/store/y7h7zb2758v34ll1zs3c03xf11xfbwn7-prowler-5.45.0-dist \
  /nix/store/4siyhfwcv74jhrk000ry3yhp7k9p31vx-prowler-5.45.0 \
  /nix/store/5kbpm2fdw3rjn86xq1l76r1y49ry3nfq-python3.14-stackit-objectstorage-1.7.0-dist \
  /nix/store/cpn25w42dsv7ryxlqgkri4y7l4idh6jx-python3.13-stackit-objectstorage-1.7.0 \
  /nix/store/p5l4g8ln3nq9gzppz4cdcg38xaqai3lq-python3.13-stackit-objectstorage-1.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stackit-objectstorage
- python313Packages.stackit-objectstorage
- prowler

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stackit-objectstorage
- python313Packages.stackit-objectstorage
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.stackit-objectstorage
- python314Packages.stackit-objectstorage
