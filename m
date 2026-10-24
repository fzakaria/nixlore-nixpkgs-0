From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 361.261006.0 -> 368.261109.0
Date: Sat, 24 Oct 2026 22:52:37 +0000
Message-ID: <578432.c6390555180@nixpkgs.nixlore.dev>
In-Reply-To: <578432@nixpkgs.nixlore.dev>
References: <578432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578432#issuecomment-6390555180
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578432`
Commit: [`c02e0978ad9adaec2fe5b7ddb7bbf1669401ec14`](https://github.com/NixOS/nixpkgs/commit/c02e0978ad9adaec2fe5b7ddb7bbf1669401ec14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c02e0978ad9adaec2fe5b7ddb7bbf1669401ec14..pull/578432/head))
Merge: [`561126def4a6a3fd4c77e8b44af103462e73ae02`](https://github.com/NixOS/nixpkgs/commit/561126def4a6a3fd4c77e8b44af103462e73ae02)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139658253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pawmhxxv5wn12g69s79f9qyb9dkgrn6m-tutanota-desktop-362.261023.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41s6c66y8haibl5iwc9jjpw6v09xdvfh-tutanota-desktop-362.261023.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tutanota-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tutanota-desktop
