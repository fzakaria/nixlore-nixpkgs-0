From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli: 2.3.14 -> 2.4.1
Date: Thu, 26 Nov 2026 03:32:06 +0000
Message-ID: <592931.c7181803164@nixpkgs.nixlore.dev>
In-Reply-To: <592931@nixpkgs.nixlore.dev>
References: <592931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592931#issuecomment-7181803164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592931`
Commit: [`7db6192aa36e957ff19dacb9c746f70c2ef63fac`](https://github.com/NixOS/nixpkgs/commit/7db6192aa36e957ff19dacb9c746f70c2ef63fac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7db6192aa36e957ff19dacb9c746f70c2ef63fac..pull/592931/head))
Merge: [`c90f74211a97091107901a98a3af97308ee2b40f`](https://github.com/NixOS/nixpkgs/commit/c90f74211a97091107901a98a3af97308ee2b40f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45748688644/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x96il223jwkc7ik50rqywd0hxz5l5g3i-diesel-cli-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bgbx67zk4jknhp5c3m25jkplcvp8c7r3-diesel-cli-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32dx6kzmkbm7f72bigl1r31y2kh34sdi-diesel-cli-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diesel-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diesel-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- diesel-cli
