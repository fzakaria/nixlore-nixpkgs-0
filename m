From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcatty: init at 1.1.80; mosh-catty: init at 0.1.8
Date: Sun, 16 Aug 2026 12:27:14 +0000
Message-ID: <552952.c5307428629@nixpkgs.nixlore.dev>
In-Reply-To: <552952@nixpkgs.nixlore.dev>
References: <552952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552952#issuecomment-5307428629
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552952`
Commit: [`6f3239c9f05f3b045a60ce2e13d80cc1de41b966`](https://github.com/NixOS/nixpkgs/commit/6f3239c9f05f3b045a60ce2e13d80cc1de41b966) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f3239c9f05f3b045a60ce2e13d80cc1de41b966..pull/552952/head))
Merge: [`690bea673fc73ab588a619308a280c45c38ce6ae`](https://github.com/NixOS/nixpkgs/commit/690bea673fc73ab588a619308a280c45c38ce6ae)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31946580845/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/b60zxvrmn6q1a8df12qm9qgnlir8b3la-netcatty-1.1.80 \
  /nix/store/inaa6jmm1k3n8mr6pkpg2iaw2cpw4z9l-mosh-catty-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6nphda9lvqkpgx0xw7xmq719gaa7kwkd-mosh-catty-0.1.8 \
  /nix/store/q9a4wbyzvyx6r8wqdjfb1nryxkshp3za-netcatty-1.1.80
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6accw7fla6dpg5f5cbxhfnbb085hc8vy-netcatty-1.1.80 \
  /nix/store/sqnzqqd7vzfh5931g3gcyfffq4gkj2ra-mosh-catty-0.1.8
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- mosh-catty
- netcatty

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- mosh-catty
- netcatty

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- mosh-catty
- netcatty
