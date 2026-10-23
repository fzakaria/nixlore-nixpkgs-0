From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.83.0 -> 1.1.0
Date: Fri, 23 Oct 2026 02:53:57 +0000
Message-ID: <559178.c6356247476@nixpkgs.nixlore.dev>
In-Reply-To: <559178@nixpkgs.nixlore.dev>
References: <559178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559178#issuecomment-6356247476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023025357.iQYTcWWNfXLf3W_JBIwVCwW2dGjkeaz7E41G9keKBfg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559178`
Commit: [`4d9b3ad97228296dbe17a11bfe35e2afa68256be`](https://github.com/NixOS/nixpkgs/commit/4d9b3ad97228296dbe17a11bfe35e2afa68256be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d9b3ad97228296dbe17a11bfe35e2afa68256be..pull/559178/head))
Merge: [`cc3dfcc44ef35543ae4773d7248c5ed997dd75ff`](https://github.com/NixOS/nixpkgs/commit/cc3dfcc44ef35543ae4773d7248c5ed997dd75ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890649659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z17hnnz0bpsyq5l86x8dqghn02vxgxg9-zarf-0.87.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqq5cmvf9ixarmz709jnh2nj82512ads-zarf-0.87.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5zn2h93bw5j10wsl3dx5jy99ngjkmg0q-zarf-0.87.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zarf
