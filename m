From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardian: devendor system libs
Date: Fri, 30 Oct 2026 05:45:52 +0000
Message-ID: <580803.c6515945476@nixpkgs.nixlore.dev>
In-Reply-To: <580803@nixpkgs.nixlore.dev>
References: <580803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580803#issuecomment-6515945476
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 580803`
Commit: [`0fd9caafa3fabe23b5f7e13b7ba16713311e149c`](https://github.com/NixOS/nixpkgs/commit/0fd9caafa3fabe23b5f7e13b7ba16713311e149c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fd9caafa3fabe23b5f7e13b7ba16713311e149c..pull/580803/head))
Merge: [`0ff52833addab1fea2544961cc6f7d0f02da24b5`](https://github.com/NixOS/nixpkgs/commit/0ff52833addab1fea2544961cc6f7d0f02da24b5)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/41001143502/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/44m5m0wd7gxn3z64nga6jdh2vsj45y3b-adguardian-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p223qa4p942n5d4901vqwwplldsckq81-adguardian-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s6sg9fwf8mcp2ijf5f283xwcknx2bl9f-adguardian-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adguardian

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adguardian

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- adguardian
