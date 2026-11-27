From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: refactor update.sh and add musl support
Date: Fri, 27 Nov 2026 20:24:00 +0000
Message-ID: <594330.c7227465030@nixpkgs.nixlore.dev>
In-Reply-To: <594330@nixpkgs.nixlore.dev>
References: <594330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594330#issuecomment-7227465030
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594330`
Commit: [`13b866e990b71beecc2ad17e541ca296e31f2a73`](https://github.com/NixOS/nixpkgs/commit/13b866e990b71beecc2ad17e541ca296e31f2a73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13b866e990b71beecc2ad17e541ca296e31f2a73..pull/594330/head))
Merge: [`915ea68eec10391e88e6ab882ee96a6e7e562d28`](https://github.com/NixOS/nixpkgs/commit/915ea68eec10391e88e6ab882ee96a6e7e562d28)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46061697312/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/2pwrscg8bsl5ays0wmzf42k6havqh1zi-antigravity-cli-1.5.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/580fpcmz5wym2gziv5s7846000afkhhc-antigravity-cli-1.5.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/bibngb4ij724ymlhwyjh9npq0ncsbnan-antigravity-cli-1.5.19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-cli
