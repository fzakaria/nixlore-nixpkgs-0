From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.teslemetry-stream: 1.2.0 -> 1.5.0
Date: Wed, 11 Nov 2026 13:30:12 +0000
Message-ID: <585285.c6797159712@nixpkgs.nixlore.dev>
In-Reply-To: <585285@nixpkgs.nixlore.dev>
References: <585285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585285#issuecomment-6797159712
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585285`
Commit: [`a3f97a6c15104079a16b41135bb92b2b94143583`](https://github.com/NixOS/nixpkgs/commit/a3f97a6c15104079a16b41135bb92b2b94143583) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3f97a6c15104079a16b41135bb92b2b94143583..pull/585285/head))
Merge: [`084997936db16c508602f7a21cae6d339254c6fd`](https://github.com/NixOS/nixpkgs/commit/084997936db16c508602f7a21cae6d339254c6fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43028782329/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nm1nl3jhxv0lzz0205ppxjbg9dra3fvg-python3.14-teslemetry-stream-1.5.0 \
  /nix/store/glc256vjqbal820v3jgqviyd1rfpf0pf-python3.13-teslemetry-stream-1.5.0 \
  /nix/store/71i3k024cwv7b2nbacqgx9inhz4p4a8p-python3.14-teslemetry-stream-1.5.0-dist \
  /nix/store/3s9xzvjhmiamggyrbsgniymzi9xkl9wc-python3.13-teslemetry-stream-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wc186r5dgziqxklq26jbdwxcgid5msc-python3.14-teslemetry-stream-1.5.0 \
  /nix/store/2yngqw1prbgbxq8i8vy218irm118gfxz-python3.13-teslemetry-stream-1.5.0 \
  /nix/store/czj708nxc0r2m8kp0af5b0cirgr4c21v-python3.13-teslemetry-stream-1.5.0-dist \
  /nix/store/vmgasgraawjf004d0s16vl5fm0wjyjvx-python3.14-teslemetry-stream-1.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhj91b3105zaarxdbd2w83s1p0lb4cna-python3.14-teslemetry-stream-1.5.0 \
  /nix/store/mbqhcwd11k2r13ibfj8jbydp3v6gryj2-python3.13-teslemetry-stream-1.5.0 \
  /nix/store/23m7y5gh0qplpqybl9mx09z9zd1993xh-python3.14-teslemetry-stream-1.5.0-dist \
  /nix/store/akxbj9nvc2yh5rklzm663lnh8r0gab9p-python3.13-teslemetry-stream-1.5.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 2 packages built:

- python313Packages.teslemetry-stream
- python314Packages.teslemetry-stream

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 2 packages built:

- python314Packages.teslemetry-stream
- python313Packages.teslemetry-stream

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.teslemetry-stream
- python314Packages.teslemetry-stream
