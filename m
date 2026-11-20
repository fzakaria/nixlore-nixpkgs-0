From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev24
Date: Fri, 20 Nov 2026 21:08:07 +0000
Message-ID: <590763.c7050654647@nixpkgs.nixlore.dev>
In-Reply-To: <590763@nixpkgs.nixlore.dev>
References: <590763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590763#issuecomment-7050654647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590763`
Commit: [`5fd0a8472146f9518a83303987df614daddd952d`](https://github.com/NixOS/nixpkgs/commit/5fd0a8472146f9518a83303987df614daddd952d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fd0a8472146f9518a83303987df614daddd952d..pull/590763/head))
Merge: [`7b05733196da6d791e2506f178f75478e6882fae`](https://github.com/NixOS/nixpkgs/commit/7b05733196da6d791e2506f178f75478e6882fae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44815754476/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydlhmarr8j4zj31k4lb8xp8638aqmdcv-python3.14-python-sat-1.9.dev24-dist \
  /nix/store/2zqj1lww3226cj5vfk5a6gzhgxjwz60m-python3.14-python-sat-1.9.dev24 \
  /nix/store/48mvmfv8bglicr4ic5zyrylrk36623rn-python3.13-python-sat-1.9.dev24-dist \
  /nix/store/xh48wzg87rpqsdm8imygqfm4h2xlrkik-python3.13-python-sat-1.9.dev24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk6pd2awbd8w479v90km8hbnmyyaa4ra-python3.14-python-sat-1.9.dev24 \
  /nix/store/97cdbd53ccvz5w0phjwxv4dr5kp5kk60-python3.14-python-sat-1.9.dev24-dist \
  /nix/store/rjwsifw0zjkwrw8350591rpx7rlfd5yk-python3.13-python-sat-1.9.dev24-dist \
  /nix/store/h7zwzkvdxci0crmmn1q5fmcsrv178lk0-python3.13-python-sat-1.9.dev24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxnzy773s7cp6fwafzxlmpphfcq3bavr-python3.14-python-sat-1.9.dev24-dist \
  /nix/store/ymkivgd4184z6vi7qj2vkcs2c3c1nb5m-python3.14-python-sat-1.9.dev24 \
  /nix/store/kwk8ijwrmhckwq27x1df05ywmvs55v1i-python3.13-python-sat-1.9.dev24-dist \
  /nix/store/h98cv9mab6c7jwskrmka28v90ywqp4ia-python3.13-python-sat-1.9.dev24
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python314Packages.python-sat
- python313Packages.python-sat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat
