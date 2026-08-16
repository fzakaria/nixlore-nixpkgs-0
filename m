From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-compat: 26.6.0 -> 26.8.0
Date: Sun, 16 Aug 2026 04:34:47 +0000
Message-ID: <553202.c5305738684@nixpkgs.nixlore.dev>
In-Reply-To: <553202@nixpkgs.nixlore.dev>
References: <553202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553202#issuecomment-5305738684
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553202`
Commit: [`6325c790bc6c1cec7cf2159268ea84f712a2ff95`](https://github.com/NixOS/nixpkgs/commit/6325c790bc6c1cec7cf2159268ea84f712a2ff95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6325c790bc6c1cec7cf2159268ea84f712a2ff95..pull/553202/head))
Merge: [`dbded5d7c6905732d06aa82d23c991b77d561acf`](https://github.com/NixOS/nixpkgs/commit/dbded5d7c6905732d06aa82d23c991b77d561acf)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31926293350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3v9kyvms79ylyijh3zmxwj8l09zbgpyi-python3.14-pytest-ansible-26.6.0 \
  /nix/store/g7pyq2c0m9xfqdmhx12nwgagj0pl4jpg-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/1z4n41kyrd7krgzl5wh1ym14gq0ma3hp-python3.13-pytest-ansible-26.6.0 \
  /nix/store/kkqk7s00ixn510s9d4xw0pnmfhvgfv0p-python3.13-molecule-26.6.0-dist \
  /nix/store/20cm9sh94py0bd97msg5i4nwr6sjaq6y-python3.14-molecule-26.6.0-dist \
  /nix/store/fazj287384llymbpimnjfn7ybhk2zbnm-python3.13-ansible-compat-26.8.0-dist \
  /nix/store/kbh2xj4i2pn8aj5rnwfcydg7kjmazffz-python3.14-ansible-compat-26.8.0 \
  /nix/store/rk8y05fljv53asdmnficdgzh4al9gm3q-python3.14-molecule-26.6.0 \
  /nix/store/2wxyscdb6k2j6gad943k2qshpzfr8alg-ansible-lint-25.8.2 \
  /nix/store/h4prqljz7rgs9y77rjs8akmndyl7b6ys-python3.14-molecule-26.6.0-dist \
  /nix/store/j2vqa7fxlxzl602n7phhzr3ps51v5i5l-ansible-navigator-26.6.0-dist \
  /nix/store/g5ll7bpz7sra5wy1x7d3l59rn73bgnyh-python3.13-molecule-26.6.0 \
  /nix/store/0b2wydczkhia28mrjayaz9x3zlxdx01y-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/3c5knkfb3mfi673cn0nqa54a2rplr391-python3.13-ansible-compat-26.8.0 \
  /nix/store/szf44bfdkx9x6xsgra7nyrplgw0wghdn-ansible-navigator-26.6.0 \
  /nix/store/dly0vk3rk8zr50q1ccbg6019pjladjyj-python3.14-ansible-compat-26.8.0-dist \
  /nix/store/x02z7ggwbmsflqcj8r5ki2m9liqpf5rd-ansible-lint-25.8.2-dist \
  /nix/store/jm0s4qa84s25pym2hja1hll76zdqqq91-python3.14-molecule-26.6.0 \
  /nix/store/9rxid2akx8akbk8s1g81mxicsij608nj-scap-security-guide-0.1.81
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/45z3v1hs7nqcr21nzcqv3mdxzz0pgcyg-ansible-navigator-26.6.0-dist \
  /nix/store/p6x5h91ll94lnr8xgy5jmxxk54n0gp2m-ansible-navigator-26.6.0 \
  /nix/store/l74ycbs5pwff3zhv531ph2a0vx4mx5wl-python3.14-molecule-26.6.0 \
  /nix/store/vgn9mn98cfb0cwmjg1vpa6lpcmjypkv3-python3.13-molecule-26.6.0-dist \
  /nix/store/qx6hw7aqamv85q4ck7n0phjfzjyvlz01-python3.13-ansible-compat-26.8.0 \
  /nix/store/2mq5sfwmf7an9nc24301ip3v7864kjgv-python3.14-molecule-26.6.0 \
  /nix/store/l2ndyvm482jmc8asp8jwqlk8ww22g1vw-python3.14-ansible-compat-26.8.0-dist \
  /nix/store/p6pysacw8sr1v9c51lbkhrjv413305c4-python3.14-pytest-ansible-26.6.0 \
  /nix/store/d0wzz2qb8ffi3ng32fgsk3qfq18915mk-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/qsm64ahl4nd2adn1wvmzhd2hlrqlv1fs-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/xhv035rdjl2q07h149ynlkapddlsgwwm-ansible-lint-25.8.2 \
  /nix/store/v4w9pz2bybgvrv71z2vfjc8xvkrmlgfs-python3.14-ansible-compat-26.8.0 \
  /nix/store/h7092ak4qa3mq6xkjqika92yih2d9wyk-python3.13-molecule-26.6.0 \
  /nix/store/y62ss6bb91hff2cjqbxci016s3df0v00-scap-security-guide-0.1.81 \
  /nix/store/gwp5yzjjihhgfalgxc0b6pkg5p89hypf-python3.14-molecule-26.6.0-dist \
  /nix/store/16qfl2byy9hv6kbpif3x6ccm9wd076sg-ansible-lint-25.8.2-dist \
  /nix/store/2jj2nnhqn85xmp42v6kl0iza0bsmix4n-python3.13-ansible-compat-26.8.0-dist \
  /nix/store/4b375y62ikshnfkvlj24416j31yllq42-python3.13-pytest-ansible-26.6.0 \
  /nix/store/zfbvfwsa4xb71vzh25y39ml5l69kga7m-python3.14-molecule-26.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lifqcl6prk4vij4m5gh5piy0pdfynlzk-python3.14-molecule-26.6.0 \
  /nix/store/smkw62sld72xbx6iszb0qsk9xpb9325v-python3.14-ansible-compat-26.8.0-dist \
  /nix/store/1j18l3jhmqvck0zh7bzf6n40kvsp3jzb-ansible-lint-25.8.2 \
  /nix/store/s2nsma4nigvl0r05xhl19vx9m0wml2lj-python3.14-molecule-26.6.0-dist \
  /nix/store/cihqdk83c5jz9524w2ni9lvirf555iqm-python3.14-molecule-26.6.0-dist \
  /nix/store/gpycczbs69qaj4lff25kckk90prh9zdl-python3.13-molecule-26.6.0-dist \
  /nix/store/8nfd8ddmjpi88g9jrvj27rnk0wyn7wmn-ansible-navigator-26.6.0 \
  /nix/store/v8zcl9z15kx4rl41y0psznlyvz1m63m0-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/3y2xc51zz01i6xhpz4f4ivclwxahzp8l-python3.14-molecule-26.6.0 \
  /nix/store/d16ck35w0dfrbq3361wgz45xjffxkma1-python3.13-molecule-26.6.0 \
  /nix/store/890r9qcm8mhz2rs99y58lnvdvkvgjfim-python3.13-ansible-compat-26.8.0-dist \
  /nix/store/ky2q324w987151f0sfs6hvdndccckh7v-python3.13-ansible-compat-26.8.0 \
  /nix/store/h8sr2i26rdi7fvqmzqgr71wa1rxaswiq-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/j65j3x71s8ijlmw7khmggxb407yghld0-ansible-lint-25.8.2-dist \
  /nix/store/6sfsdjkdwgms4gqr430fag6ak7f5sj4i-python3.14-ansible-compat-26.8.0 \
  /nix/store/49w91q3ywqdgkx82f3a3fcx84rsfrijf-ansible-navigator-26.6.0-dist \
  /nix/store/5n4wf40xl5c9mi52j5g6cxlndm5g49md-python3.13-pytest-ansible-26.6.0 \
  /nix/store/jmmm0bgy8bnxqcrfq9fxdd24mskj928c-python3.14-pytest-ansible-26.6.0
```
---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- ansible-lint
- ansible-navigator
- molecule
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.pytest-ansible
- python314Packages.ansible-compat
- python314Packages.molecule
- python314Packages.pytest-ansible
- scap-security-guide

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- ansible-lint
- ansible-navigator
- molecule
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.pytest-ansible
- python314Packages.ansible-compat
- python314Packages.molecule
- python314Packages.pytest-ansible
- scap-security-guide

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- ansible-lint
- ansible-navigator
- molecule
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.pytest-ansible
- python314Packages.ansible-compat
- python314Packages.molecule
- python314Packages.pytest-ansible
