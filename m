From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.okta: 3.4.4 -> 3.4.6
Date: Sat, 31 Oct 2026 09:40:13 +0000
Message-ID: <502226.c6541801984@nixpkgs.nixlore.dev>
In-Reply-To: <502226@nixpkgs.nixlore.dev>
References: <502226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502226#issuecomment-6541801984
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 502226`
Commit: [`5abc01660c6d12aaf08e6f1a5a00af4abb7a8271`](https://github.com/NixOS/nixpkgs/commit/5abc01660c6d12aaf08e6f1a5a00af4abb7a8271) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5abc01660c6d12aaf08e6f1a5a00af4abb7a8271..pull/502226/head))
Merge: [`af424e6c21a5800a188a768ac54e429f3f80784f`](https://github.com/NixOS/nixpkgs/commit/af424e6c21a5800a188a768ac54e429f3f80784f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41185746557/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jix0l7sfz8j9l2xfhj07sak9xksvjb1f-python3.14-okta-3.4.6 \
  /nix/store/63v0ml46r2m35nwfcbjxp6vpzxbbfazh-python3.13-okta-3.4.6 \
  /nix/store/slyssd5xavhmk9j0577fla6wqhxjdscw-prowler-5.47.0 \
  /nix/store/00snncnhyixxz6sbmzanhlymn0myqcj8-python3.13-okta-3.4.6-dist \
  /nix/store/3g43v499b22kgc2wn42w2n09583362li-prowler-5.47.0-dist \
  /nix/store/87i38w3c5cr2f6hb3rpr5r87wxgc72n0-python3.14-okta-3.4.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lsh3n10r2hb1y5mwaw4adik8rn0f5g3p-prowler-5.47.0 \
  /nix/store/8pl6hzr3sm2wgvxv3r9fijj76cm665pi-prowler-5.47.0-dist \
  /nix/store/p9zkd9ispkivw6vjs1h05rjqw6khgwym-python3.14-okta-3.4.6 \
  /nix/store/7waq8qf9ghfnnpryhm5maqwcsd2nfhyv-python3.13-okta-3.4.6 \
  /nix/store/mix5spk52rjlkpl0gkrwlqywh3q9rqgh-python3.13-okta-3.4.6-dist \
  /nix/store/56vbsgjwcdsznj8y7b6nl6iz3z0llgm7-python3.14-okta-3.4.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i9qn3pazgvxp575d9n9w9pnhw9n6yhy-prowler-5.47.0-dist \
  /nix/store/i178fa2ywm0y16cmi61299z5sqc2kbi9-prowler-5.47.0 \
  /nix/store/hh1lfdl165zs4jy88gjnvgljmg1l9aii-python3.14-okta-3.4.6 \
  /nix/store/ycac1x6ab6kg8whhwddmpnj9iwliqlcl-python3.14-okta-3.4.6-dist \
  /nix/store/xjfv4i2l9gigq5g8vl0msd79176v7zn8-python3.13-okta-3.4.6-dist \
  /nix/store/p0s3z3whsgiz1a8wf4mg49qvklkv6dqq-python3.13-okta-3.4.6
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- gimme-aws-creds

  :white_check_mark: 3 packages built:

- python314Packages.okta
- python313Packages.okta
- prowler

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gimme-aws-creds

  :white_check_mark: 3 packages built:

- python314Packages.okta
- python313Packages.okta
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gimme-aws-creds

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.okta
- python314Packages.okta
