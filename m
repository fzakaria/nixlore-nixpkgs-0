From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: 6.20.01 -> 6.20.02
Date: Fri, 23 Oct 2026 22:28:17 +0000
Message-ID: <577132.c6375991199@nixpkgs.nixlore.dev>
In-Reply-To: <577132@nixpkgs.nixlore.dev>
References: <577132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577132#issuecomment-6375991199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577132`
Commit: [`380eebbba40db070e278065a78b168b19d8b9c01`](https://github.com/NixOS/nixpkgs/commit/380eebbba40db070e278065a78b168b19d8b9c01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/380eebbba40db070e278065a78b168b19d8b9c01..pull/577132/head))
Merge: [`5c0db5fdce77cc50aab68cc167e55394a03941e8`](https://github.com/NixOS/nixpkgs/commit/5c0db5fdce77cc50aab68cc167e55394a03941e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033438504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zdp49kjrzxs4c1hvzkbcwgxy9lyhgycj-getmail6-6.20.02-dist \
  /nix/store/8j8f4694r9z2pmanbvcxwal4vj9rbxnr-getmail6-6.20.02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fq17n86ljvw1vkhsj5hsa912y9sfxwxw-getmail6-6.20.02-dist \
  /nix/store/wy2sxy5kng4525hr58b03dws3icy9f9f-getmail6-6.20.02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- getmail6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- getmail6

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- getmail6
