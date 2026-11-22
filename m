From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalping-cli: 1.6.1 -> 1.7.0
Date: Sun, 22 Nov 2026 07:37:13 +0000
Message-ID: <591517.c7076021937@nixpkgs.nixlore.dev>
In-Reply-To: <591517@nixpkgs.nixlore.dev>
References: <591517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591517#issuecomment-7076021937
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 591517 --tests`
Commit: [`7355edba0790e3020c542d0459252744c5270287`](https://github.com/NixOS/nixpkgs/commit/7355edba0790e3020c542d0459252744c5270287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7355edba0790e3020c542d0459252744c5270287..pull/591517/head))
Merge: [`a4722f546fa0ff5205edf595a23e930f50a46405`](https://github.com/NixOS/nixpkgs/commit/a4722f546fa0ff5205edf595a23e930f50a46405)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/44998761084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hs2c3y02r9w8r3riprb7ayvkl7wdwiv4-globalping-cli-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/p3hr0vxrig4vzkyg1d4597vwka46mf3z-globalping-cli-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/iqlp4xs2x6hb89bm2hb3cvzzf5wf0xc9-globalping-cli-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- globalping-cli
