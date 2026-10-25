From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrtf: 0.21.10 -> 0.21.14
Date: Sun, 25 Oct 2026 06:36:12 +0000
Message-ID: <573100.c6394449299@nixpkgs.nixlore.dev>
In-Reply-To: <573100@nixpkgs.nixlore.dev>
References: <573100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573100#issuecomment-6394449299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573100`
Commit: [`7747461465c889334a16c9cf4c19cb295a24258e`](https://github.com/NixOS/nixpkgs/commit/7747461465c889334a16c9cf4c19cb295a24258e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7747461465c889334a16c9cf4c19cb295a24258e..pull/573100/head))
Merge: [`189ae632ec45943f6add61583194a0565b3c40fe`](https://github.com/NixOS/nixpkgs/commit/189ae632ec45943f6add61583194a0565b3c40fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40168193323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5asdjcapzjzkki36mbdvwnf2dvc7wkqy-recoll-krunner-1.43.9 \
  /nix/store/r85n1glyrs0lhrga7sa155qg62hvkfx5-recoll-kio-1.43.9 \
  /nix/store/hhddchyrs9ahy00nakypzw53jwgasc15-earlybird-4.6.1 \
  /nix/store/l2xx6vzz8rja1bmy5ii99xf6lxi04n1z-recoll-1.43.9 \
  /nix/store/gw1ijhjfbshkwplz20jwlj25sy87q147-unrtf-0.21.13 \
  /nix/store/rl4j8jzzva1yld6n6j5b528siy1nvdy0-rlama-0.1.39 \
  /nix/store/7aq7gckv5kgb3xr7p7g8ia7ivadqk1r9-unrtf-0.21.13-man \
  /nix/store/35d1wppfhrmpmc9bm4j8c9fvc37zp4l3-recoll-1.43.9 \
  /nix/store/2lwx0n3dpl80a1bpng3wq9radbq2lgjq-recoll-1.43.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6104lq8i77lbzqaj3rzank03rqxc11gf-unrtf-0.21.13 \
  /nix/store/537p6d93sx4xyy0ab5wjdyfwvkbml8zz-earlybird-4.6.1 \
  /nix/store/lvc0nvaqgzqx2zwfm16czlmkfvqmfayh-unrtf-0.21.13-man \
  /nix/store/jd6mf0hbryvr0b8yzfrr89l06il5wf7l-recoll-kio-1.43.9 \
  /nix/store/5l1jbja6nkfaz94gvwgig003z2l8zz2i-recoll-1.43.9 \
  /nix/store/klrx43x8kisni7piz2z2mskj3sjc5y95-rlama-0.1.39 \
  /nix/store/dfz52nwvpcbd3ly9jhi1sr015afwd4m6-recoll-krunner-1.43.9 \
  /nix/store/a56xyv81v9qwvdl6k5dh6ghlq662asmm-recoll-1.43.9 \
  /nix/store/dzxkdh12q63shki3cx6f8g99d3f7rgn0-recoll-1.43.9
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- earlybird
- python313Packages.recoll
- recoll (python314Packages.recoll)
- recoll-nox
- rlama
- unrtf
- recoll-krunner
- recoll-kio

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- earlybird
- recoll (python314Packages.recoll)
- python313Packages.recoll
- recoll-nox
- recoll-kio
- unrtf
- recoll-krunner
- rlama

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- earlybird
- rlama
- unrtf
