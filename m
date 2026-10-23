From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_wmbus: 1.1.0 -> d2be82c
Date: Fri, 23 Oct 2026 06:12:50 +0000
Message-ID: <556731.c6358707526@nixpkgs.nixlore.dev>
In-Reply-To: <556731@nixpkgs.nixlore.dev>
References: <556731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556731#issuecomment-6358707526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556731`
Commit: [`4ad14660a02889b554cacc2ef24de6f5fa83fa6b`](https://github.com/NixOS/nixpkgs/commit/4ad14660a02889b554cacc2ef24de6f5fa83fa6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ad14660a02889b554cacc2ef24de6f5fa83fa6b..pull/556731/head))
Merge: [`44a3410f6b423cb78bdf8ecb6880548d9a4acbab`](https://github.com/NixOS/nixpkgs/commit/44a3410f6b423cb78bdf8ecb6880548d9a4acbab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39909838413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdsl2l6bhdx4ih3skqrry17vhnz790vd-rtl-wmbus-d2be82c
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lclibh4zyzlrcxdrlg3sb9d2k6pn3q8a-rtl-wmbus-d2be82c
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rtl_wmbus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rtl_wmbus

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rtl_wmbus
