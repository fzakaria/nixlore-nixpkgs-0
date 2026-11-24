From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymetno: 0.13.0 -> 0.14.0
Date: Tue, 24 Nov 2026 20:31:13 +0000
Message-ID: <592688.c7143671053@nixpkgs.nixlore.dev>
In-Reply-To: <592688@nixpkgs.nixlore.dev>
References: <592688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592688#issuecomment-7143671053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592688`
Commit: [`8817f03c63a40f0e7125e0b1eb2a21cde97153db`](https://github.com/NixOS/nixpkgs/commit/8817f03c63a40f0e7125e0b1eb2a21cde97153db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8817f03c63a40f0e7125e0b1eb2a21cde97153db..pull/592688/head))
Merge: [`45cd2bb226a5febebcf8fa856e1090436c36c5eb`](https://github.com/NixOS/nixpkgs/commit/45cd2bb226a5febebcf8fa856e1090436c36c5eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480163945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z6snzgyb87qz63fw4rbwzn1s816q9a2i-homeassistant-test-met-2026.11.3 \
  /nix/store/gvg5qdmp940ia6p3dmd4ynb1kgcqq7nb-python3.13-pymetno-0.14.0-dist \
  /nix/store/2dqrwlxssfrr4pncllrxysrp43zix0fx-python3.14-pymetno-0.14.0 \
  /nix/store/n2rhhy6ggfdz3xp675srw7a3jh4h5zzp-python3.13-pymetno-0.14.0 \
  /nix/store/xzjhcxpc21bxm4q7k0lm3hxww41yn1gs-python3.14-pymetno-0.14.0-dist \
  /nix/store/3gm6i4akpdb4qikinxh626683x5g89g2-homeassistant-test-onboarding-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j54658s9bj9659xd40i4c44ffiljrg48-python3.13-pymetno-0.14.0 \
  /nix/store/lx8bn26q7smqwsg0i1khys66jdrg4q23-homeassistant-test-onboarding-2026.11.3 \
  /nix/store/sl4854q3z9xaz76z06hbmkd430s3qg0n-python3.14-pymetno-0.14.0 \
  /nix/store/92ifrkw3sbjsbw16fi5rcgsy3z13yyxv-python3.13-pymetno-0.14.0-dist \
  /nix/store/zqrmi545vy7vy9fax7qyh9fhnsp22j31-homeassistant-test-met-2026.11.3 \
  /nix/store/gbcksjppnnm8m89yrknv69sn5ra4q4cl-python3.14-pymetno-0.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khpyvjkrvjpddpcay7dqmvgpgr7m6vps-python3.13-pymetno-0.14.0-dist \
  /nix/store/i0740ngvnr65cymqx89sjzw7wbakrlbq-python3.14-pymetno-0.14.0 \
  /nix/store/wh79py2fd3il43h9bpmpnabdl4v7nf91-python3.14-pymetno-0.14.0-dist \
  /nix/store/ry8p3y5558dmafv6d21q7drjsxhssvvx-python3.13-pymetno-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pymetno
- python314Packages.pymetno
- tests.home-assistant-components.met
- tests.home-assistant-components.onboarding

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.pymetno
- python313Packages.pymetno
- tests.home-assistant-components.met
- tests.home-assistant-components.onboarding

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pymetno
- python314Packages.pymetno
