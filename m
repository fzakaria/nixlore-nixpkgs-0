From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel-language-server: use openssl over vendored version
Date: Wed, 07 Oct 2026 02:22:42 +0000
Message-ID: <571148.c6029537382@nixpkgs.nixlore.dev>
In-Reply-To: <571148@nixpkgs.nixlore.dev>
References: <571148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571148#issuecomment-6029537382
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571148`
Commit: [`6e02008dd745af66cd526798a9edca6182cea70c`](https://github.com/NixOS/nixpkgs/commit/6e02008dd745af66cd526798a9edca6182cea70c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e02008dd745af66cd526798a9edca6182cea70c..pull/571148/head))
Merge: [`c7299aa56f231d3d3114e6199f7b4efa4d1d58ad`](https://github.com/NixOS/nixpkgs/commit/c7299aa56f231d3d3114e6199f7b4efa4d1d58ad)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/37560764665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4h3bpsacpvbi07n1c7dvsfb1ig05ihqh-steel-language-server-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i1iwqnbyh2h3vg47fccfmp7qvrb0czqq-steel-language-server-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5sa4n8m57wwpxlijpd3y5ivwiil2qdd9-steel-language-server-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steel-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steel-language-server

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steel-language-server
