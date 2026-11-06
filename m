From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mscerts: 2026.8.28 -> 2026.10.27
Date: Fri, 06 Nov 2026 01:04:35 +0000
Message-ID: <583798.c6673816503@nixpkgs.nixlore.dev>
In-Reply-To: <583798@nixpkgs.nixlore.dev>
References: <583798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583798#issuecomment-6673816503
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583798`
Commit: [`38f4dddd0b8f3a9cecc167b9e60594534c34c741`](https://github.com/NixOS/nixpkgs/commit/38f4dddd0b8f3a9cecc167b9e60594534c34c741) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38f4dddd0b8f3a9cecc167b9e60594534c34c741..pull/583798/head))
Merge: [`7393611b8775d420afef5578c2f3b33920c83232`](https://github.com/NixOS/nixpkgs/commit/7393611b8775d420afef5578c2f3b33920c83232)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140362904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4lsf268sicj2c279g7dybhcb1b427hv-python3.14-mscerts-2026.10.27-dist \
  /nix/store/0axjxw2ndm2x81frcxzqfjhf5yykmh9z-python3.14-mscerts-2026.10.27 \
  /nix/store/bi4chx9vypi0lni3ck60j5dnzgm9a5jf-python3.13-signify-0.9.3-dist \
  /nix/store/wzfmndyasvhm9yh93rk0r4sl2ys4y6d3-python3.14-signify-0.9.3 \
  /nix/store/mdb834wq3si9q376y8w4wn8kn8f0ham8-python3.13-mscerts-2026.10.27 \
  /nix/store/nkscdci9b44g42nqzjilzi56h0kq6nxs-python3.13-signify-0.9.3 \
  /nix/store/ax5w83z5g2awmw6sz998pic1d3var875-python3.14-signify-0.9.3-dist \
  /nix/store/hkfhk2jgfwv6agfj665s3shn4244zhmh-python3.13-mscerts-2026.10.27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bip2krvm0302bbczz1sasglhhagdpfbv-python3.13-signify-0.9.3 \
  /nix/store/dns2cb22jshc0li8psgs2llbijijdn6q-python3.14-signify-0.9.3 \
  /nix/store/jbyhkc3zxlxngvibrqz85w877wdd6gg5-python3.14-mscerts-2026.10.27 \
  /nix/store/4qhq7r5j5m9m6ad95rmihykakh62x45c-python3.13-signify-0.9.3-dist \
  /nix/store/qpyrp641ifjvlssxc0agvaz3cv9psj52-python3.13-mscerts-2026.10.27-dist \
  /nix/store/6c3a3nk3r70hgrm7y6z5wzcw3qla63m0-python3.13-mscerts-2026.10.27 \
  /nix/store/20nzj97xyw1cfvkjq8kprz4dz8f7d7vr-python3.14-signify-0.9.3-dist \
  /nix/store/ra34n6j1pdhr5awa9lac2xq7pi2c73mk-python3.14-mscerts-2026.10.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3fbfzndq2sivqybqyg5gia2gv04aqql-python3.13-mscerts-2026.10.27 \
  /nix/store/04h3j806fll4sdzg2l5x2v22gd6b425g-python3.14-mscerts-2026.10.27-dist \
  /nix/store/lr5ppls2krvjslkk7rnxxqgfmam1zd8f-python3.14-mscerts-2026.10.27 \
  /nix/store/sn57g85s2jarki6pqpfwv9w86wzzd4hd-python3.13-mscerts-2026.10.27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mscerts
- python314Packages.signify
- python314Packages.mscerts
- python313Packages.signify

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mscerts
- python314Packages.signify
- python314Packages.mscerts
- python313Packages.signify

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.signify
- python314Packages.signify

  :white_check_mark: 2 packages built:

- python313Packages.mscerts
- python314Packages.mscerts
