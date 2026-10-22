From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildrop: 4.0.4 -> 4.0.5
Date: Thu, 22 Oct 2026 06:46:05 +0000
Message-ID: <569025.c6334586440@nixpkgs.nixlore.dev>
In-Reply-To: <569025@nixpkgs.nixlore.dev>
References: <569025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569025#issuecomment-6334586440
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569025`
Commit: [`44f5aafd5eb2f7ed70af80caf03380b7c3374bb7`](https://github.com/NixOS/nixpkgs/commit/44f5aafd5eb2f7ed70af80caf03380b7c3374bb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44f5aafd5eb2f7ed70af80caf03380b7c3374bb7..pull/569025/head))
Merge: [`6bc83a096361f7acb5df79f1e566ef8fa5fa972c`](https://github.com/NixOS/nixpkgs/commit/6bc83a096361f7acb5df79f1e566ef8fa5fa972c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39628091740/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2sh5xqxmg84c0888xxg2nv10kxqrvw4-maildrop-4.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4jqlc82wrkgg7pl3jwyfcqwqk2bbwr7-maildrop-4.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maildrop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- maildrop

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
