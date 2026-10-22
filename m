From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliyun-cli: 3.5.1 -> 3.5.2
Date: Thu, 22 Oct 2026 19:01:37 +0000
Message-ID: <562361.c6348892721@nixpkgs.nixlore.dev>
In-Reply-To: <562361@nixpkgs.nixlore.dev>
References: <562361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562361#issuecomment-6348892721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562361`
Commit: [`9e65d4d21ad6aa2278aa8bdf69fc2b1a555e9f6b`](https://github.com/NixOS/nixpkgs/commit/9e65d4d21ad6aa2278aa8bdf69fc2b1a555e9f6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e65d4d21ad6aa2278aa8bdf69fc2b1a555e9f6b..pull/562361/head))
Merge: [`308a33e081159d058d9958e9c68093171a6b11ed`](https://github.com/NixOS/nixpkgs/commit/308a33e081159d058d9958e9c68093171a6b11ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39835103886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v98f79k3dancgang4yffxmxbbayvdlvi-aliyun-cli-3.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92qbdjn5wgcvaxf3zw544rr9iznzqi8b-aliyun-cli-3.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc2wjhqwkdbbiqylnh75fnxisws99rhh-aliyun-cli-3.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aliyun-cli
