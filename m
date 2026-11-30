From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdfury: 1.6.1 -> 1.7.0
Date: Mon, 30 Nov 2026 14:07:26 +0000
Message-ID: <595564.c7280870563@nixpkgs.nixlore.dev>
In-Reply-To: <595564@nixpkgs.nixlore.dev>
References: <595564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595564#issuecomment-7280870563
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595564`
Commit: [`27421eb3bd7c9e05c09ab97742953e01b31716cb`](https://github.com/NixOS/nixpkgs/commit/27421eb3bd7c9e05c09ab97742953e01b31716cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27421eb3bd7c9e05c09ab97742953e01b31716cb..pull/595564/head))
Merge: [`fb77d596616cb564aab4929a9e8d6e43fcb36af5`](https://github.com/NixOS/nixpkgs/commit/fb77d596616cb564aab4929a9e8d6e43fcb36af5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46434606013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6mdzgd81h7n6pk1sa5c84yz722fd3m0-python3.14-hdfury-1.7.0 \
  /nix/store/ci7fi2afasyp2h0zyyp0zivq5vm295lq-python3.13-hdfury-1.7.0 \
  /nix/store/yn0s3h7nvjyivpjlidqwjyzd85qh0cbx-homeassistant-test-hdfury-2026.11.3 \
  /nix/store/c3nqq44p4lvmsgqhdrhhpczl6qcyfxif-python3.14-hdfury-1.7.0-dist \
  /nix/store/wfmbssymkb46yagn60ma3dzf9bpsc4rf-python3.13-hdfury-1.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jn54g7nl73h05smhvs2qbdk42nijzdzf-python3.14-hdfury-1.7.0-dist \
  /nix/store/b24i4fx2ml6affb4l69xi7y4zl7df61q-homeassistant-test-hdfury-2026.11.3 \
  /nix/store/r7hk3781hgqr6pr6skvd1n89db0zqvbh-python3.13-hdfury-1.7.0 \
  /nix/store/hg9ypcriwgn47rngqcc0mxjs9ip0654l-python3.13-hdfury-1.7.0-dist \
  /nix/store/752j3528zqhrvm2yk9m7fcj560i6nqd5-python3.14-hdfury-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wsmdkaz38k93j6nhv2pjpz3pqd38nwnf-python3.14-hdfury-1.7.0 \
  /nix/store/bpg1phlsmc8b17i68ggybyx9z97p31k5-python3.13-hdfury-1.7.0-dist \
  /nix/store/4jpq7d67yvc0xqdxzfckbm1z9hxna7q0-python3.13-hdfury-1.7.0 \
  /nix/store/qwaplgwjfpw88ncbbfiw0fmqdk14rhgh-python3.14-hdfury-1.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.hdfury
- python314Packages.hdfury
- tests.home-assistant-components.hdfury

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.hdfury
- python314Packages.hdfury
- tests.home-assistant-components.hdfury

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.hdfury
- python314Packages.hdfury
