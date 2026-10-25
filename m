From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.29.0 -> 0.39.0
Date: Sun, 25 Oct 2026 06:06:35 +0000
Message-ID: <568678.c6394221503@nixpkgs.nixlore.dev>
In-Reply-To: <568678@nixpkgs.nixlore.dev>
References: <568678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568678#issuecomment-6394221503
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568678`
Commit: [`2112bb7c7a892b019a47e4c8f362441eb34f40d9`](https://github.com/NixOS/nixpkgs/commit/2112bb7c7a892b019a47e4c8f362441eb34f40d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2112bb7c7a892b019a47e4c8f362441eb34f40d9..pull/568678/head))
Merge: [`7169193341272a42c11463e934f3b56e3d33f096`](https://github.com/NixOS/nixpkgs/commit/7169193341272a42c11463e934f3b56e3d33f096)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167305591/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbcahwrkllm7phgfl22dj494y4ifj9rz-upterm-0.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dy21wbk32sdknm9w3acm8awa9cc4q5bw-upterm-0.39.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/migch1gxg54dr7q6pi6zdxxzfca8a9sn-upterm-0.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- upterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- upterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- upterm
