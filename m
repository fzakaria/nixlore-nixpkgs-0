From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.22.6+133 -> 1.23.3+142
Date: Sun, 18 Jan 2026 05:58:18 +0000
Message-ID: <481195.c3764952661@nixpkgs.nixlore.dev>
In-Reply-To: <481195@nixpkgs.nixlore.dev>
References: <481195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481195#issuecomment-3764952661
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481195`
Commit: [`70413040abc1642d1427635ae615abb208669e14`](https://github.com/NixOS/nixpkgs/commit/70413040abc1642d1427635ae615abb208669e14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70413040abc1642d1427635ae615abb208669e14..pull/481195/head))
Merge: [`032d91ce7a1166ee0637eb6e94d7bf91beaa7df5`](https://github.com/NixOS/nixpkgs/commit/032d91ce7a1166ee0637eb6e94d7bf91beaa7df5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21106973059

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481195-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh9i2ixy0hdzg98zb544rvd6v9yxlhh3-mhabit-1.23.3+142 \
  /nix/store/az06qqf191qg62hz8kxn5s3qr8avh8hk-mhabit-1.23.3+142-debug \
  /nix/store/1rjfki1zwd16x12d3j9b5rvf6xd19jzc-mhabit-1.23.3+142-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481195-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk2q6hwmn9p3ssqykdcnfya2igr4qwky-mhabit-1.23.3+142 \
  /nix/store/3y1izzbw0bkx5avlssx45n42dfazzw3h-mhabit-1.23.3+142-debug \
  /nix/store/f61967x6invjfap0kaq7430xi60nkqjr-mhabit-1.23.3+142-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache
