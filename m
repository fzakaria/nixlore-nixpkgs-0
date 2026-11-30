From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-http: 1.18.0 -> 1.19.1
Date: Mon, 30 Nov 2026 09:19:59 +0000
Message-ID: <595402.c7274057682@nixpkgs.nixlore.dev>
In-Reply-To: <595402@nixpkgs.nixlore.dev>
References: <595402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595402#issuecomment-7274057682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130091959.Hi7GFcTgAT5Z0Yy7Ytwd1NKDvSUfBYVeoIjV_a83hb0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595402`
Commit: [`c1f973b2ec9609c778f99ec77658e6a194d0944e`](https://github.com/NixOS/nixpkgs/commit/c1f973b2ec9609c778f99ec77658e6a194d0944e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1f973b2ec9609c778f99ec77658e6a194d0944e..pull/595402/head))
Merge: [`fe755d5bd9db45f20caa6c2b5ca6261a7f737f52`](https://github.com/NixOS/nixpkgs/commit/fe755d5bd9db45f20caa6c2b5ca6261a7f737f52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46387590387/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6wbwcj4fjjqcha3qc2rcddw1smz4ddjy-python3.14-microsoft-kiota-http-1.19.0-dist \
  /nix/store/zld6hslc6navbb7v4kd66idaya03aqdw-python3.13-microsoft-kiota-http-1.19.0 \
  /nix/store/6dv27z1hna4v89r9mn4bxmmzvhgacmh8-python3.14-microsoft-kiota-http-1.19.0 \
  /nix/store/dbcdrmqv74lv13d6dhajxymqim6pwqvb-python3.13-microsoft-kiota-http-1.19.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybsh6fp37wn949l82q7m95rijgfr7i87-python3.13-microsoft-kiota-http-1.19.0-dist \
  /nix/store/4sbyl2dns24ap78kfblc0jxxi0qc1pbk-python3.13-microsoft-kiota-http-1.19.0 \
  /nix/store/418fpi4iz3i6l65yf4b15la4316wr7n7-python3.14-microsoft-kiota-http-1.19.0 \
  /nix/store/afdmjq55haibpvi9x40ci2lshhbzdhkd-python3.14-microsoft-kiota-http-1.19.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s1ww5d08awwxqyws320mpzzszq3bbxd-python3.13-microsoft-kiota-http-1.19.0 \
  /nix/store/amryh2bp051mfzb9gqzx92xr5d78az6r-python3.14-microsoft-kiota-http-1.19.0-dist \
  /nix/store/n0n6j66bc1rwb27hgia7vaq4ldha9v5c-python3.13-microsoft-kiota-http-1.19.0-dist \
  /nix/store/amn183s1i83r64ldfirhkhymm4kq0wrh-python3.14-microsoft-kiota-http-1.19.0
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
- prowler
- authentik

  :white_check_mark: 2 packages built:

- python313Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-http

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
- prowler
- authentik

  :white_check_mark: 2 packages built:

- python313Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-http

---
### `aarch64-darwin` (sandbox = true)

  :x: 11 packages failed to build:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite

  :white_check_mark: 2 packages built:

- python313Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-http
