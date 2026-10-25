From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldef: 3.11.26 -> 3.11.27
Date: Sun, 25 Oct 2026 08:52:23 +0000
Message-ID: <578318.c6395616655@nixpkgs.nixlore.dev>
In-Reply-To: <578318@nixpkgs.nixlore.dev>
References: <578318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578318#issuecomment-6395616655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578318`
Commit: [`bc8d59964b3c4053a1414b957d4270062d7dabb3`](https://github.com/NixOS/nixpkgs/commit/bc8d59964b3c4053a1414b957d4270062d7dabb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc8d59964b3c4053a1414b957d4270062d7dabb3..pull/578318/head))
Merge: [`8a71e4c8a0250652a47582f4d7085ebcad294bc8`](https://github.com/NixOS/nixpkgs/commit/8a71e4c8a0250652a47582f4d7085ebcad294bc8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177540737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbap70d1r4avb9q4iswcmd1h6ilf4crs-sqldef-3.11.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkrllffnnhj0gv404pqvs1my9qhsbhql-sqldef-3.11.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfpzsmj8hkqxwqglld5hib3551539knr-sqldef-3.11.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqldef

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqldef

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sqldef
