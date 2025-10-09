From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapac: init at 0.9.3
Date: Thu, 09 Oct 2025 19:26:30 +0000
Message-ID: <428745.c3387220953@nixpkgs.nixlore.dev>
In-Reply-To: <428745@nixpkgs.nixlore.dev>
References: <428745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428745#issuecomment-3387220953
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428745`
Commit: [`c874755ee9485757713e4f8f52a7f19425571061`](https://github.com/NixOS/nixpkgs/commit/c874755ee9485757713e4f8f52a7f19425571061) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c874755ee9485757713e4f8f52a7f19425571061..pull/428745/head))
Merge: [`a6bfff3ba3209afd5094572749e3514d583be2fe`](https://github.com/NixOS/nixpkgs/commit/a6bfff3ba3209afd5094572749e3514d583be2fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18386506023

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aggvn3pffln3v2j6i701251j18nb74px-metapac-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bfk0xzhv8w969ip8rszp1mpqdqvili4z-metapac-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfcrrhlyj9pr8ah4zicpkrrzflp37sn2-metapac-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8qxz7sxps940gbgs2bi1x2nyw9h9cc58-metapac-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metapac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metapac

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metapac

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metapac
