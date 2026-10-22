From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: 2.2.1 -> 2.2.2
Date: Thu, 22 Oct 2026 08:12:51 +0000
Message-ID: <569041.c6336032168@nixpkgs.nixlore.dev>
In-Reply-To: <569041@nixpkgs.nixlore.dev>
References: <569041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569041#issuecomment-6336032168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569041`
Commit: [`9405b046163bc98fca7569f9ad796463e61d98d3`](https://github.com/NixOS/nixpkgs/commit/9405b046163bc98fca7569f9ad796463e61d98d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9405b046163bc98fca7569f9ad796463e61d98d3..pull/569041/head))
Merge: [`2aa97c7b612d3a1ed40d2e6bdeba7e953332b24c`](https://github.com/NixOS/nixpkgs/commit/2aa97c7b612d3a1ed40d2e6bdeba7e953332b24c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39637975797/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/as87rwfiqfbflds0bwhf2ap9484pr375-lcalc-2.2.2 \
  /nix/store/5vhm8qyc8iy5xd0dmh54vkzbcq98f5n5-sage-10.9 \
  /nix/store/g3laxahwmrk7dd16w6jnywzgg9rgdim3-sage-10.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/spv3yxypgwrs4klbzg08m0d5pih5dn8q-lcalc-2.2.2 \
  /nix/store/5qijkbyb1rq2h78a8wiri9fh7pjm4d1z-sage-10.9 \
  /nix/store/qqpp6fa6cglzzsfbjw26vbwfkrircm77-sage-10.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wi3df96wwn6k1h8vyngnlakyfc9hi97h-lcalc-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lcalc
- sage
- sageWithDoc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lcalc
- sage
- sageWithDoc

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- lcalc
