From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.5.1 -> 17.6.1
Date: Thu, 11 Jun 2026 01:32:50 +0000
Message-ID: <530478.c4676365147@nixpkgs.nixlore.dev>
In-Reply-To: <530478@nixpkgs.nixlore.dev>
References: <530478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530478#issuecomment-4676365147
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530478`
Commit: [`9fc941dcf117333776529cae838c4bd601507ca2`](https://github.com/NixOS/nixpkgs/commit/9fc941dcf117333776529cae838c4bd601507ca2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fc941dcf117333776529cae838c4bd601507ca2..pull/530478/head))
Merge: [`7dfcaa35c7d14b18e870bf4a5a79ded54a7cfdfb`](https://github.com/NixOS/nixpkgs/commit/7dfcaa35c7d14b18e870bf4a5a79ded54a7cfdfb)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27317501654/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mhjij50sydixhh83ig76xzyyzzp990vk-topgrade-17.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c824z5ra406bd0dp6mr3yvldlb9b8hf2-topgrade-17.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1ysi3jfac2vchnkmyhdz2rv0kg7smjmx-topgrade-17.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
