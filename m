From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcpc: 0.52.1 -> 0.53.0
Date: Fri, 23 Oct 2026 11:57:10 +0000
Message-ID: <552674.c6364319004@nixpkgs.nixlore.dev>
In-Reply-To: <552674@nixpkgs.nixlore.dev>
References: <552674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552674#issuecomment-6364319004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552674`
Commit: [`568a231b0a8221eb34379c31838498f70ded4a49`](https://github.com/NixOS/nixpkgs/commit/568a231b0a8221eb34379c31838498f70ded4a49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/568a231b0a8221eb34379c31838498f70ded4a49..pull/552674/head))
Merge: [`98d4545f4e56c8c69ace7e23e21fa2c5d9fe284e`](https://github.com/NixOS/nixpkgs/commit/98d4545f4e56c8c69ace7e23e21fa2c5d9fe284e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39947840046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxp91w7mk7pg498hm3zjr4qbp2ha3b9k-xcpc-0.53.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fy9xpw67wyj4qgaarf79zx7486l1vwsd-xcpc-0.53.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xcpc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xcpc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
