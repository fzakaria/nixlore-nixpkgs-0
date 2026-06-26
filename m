From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exa-py: 2.13.1-unstable-2026-06-03 -> 2.14.0
Date: Fri, 26 Jun 2026 00:19:46 +0000
Message-ID: <532743.c4805310277@nixpkgs.nixlore.dev>
In-Reply-To: <532743@nixpkgs.nixlore.dev>
References: <532743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532743#issuecomment-4805310277
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 532743`
Commit: [`2e711aa5647da8cc3ba781adba57917557a9415c`](https://github.com/NixOS/nixpkgs/commit/2e711aa5647da8cc3ba781adba57917557a9415c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e711aa5647da8cc3ba781adba57917557a9415c..pull/532743/head))
Merge: [`5bd7050b2db180c2053017ae8cc3b6fc256a91c4`](https://github.com/NixOS/nixpkgs/commit/5bd7050b2db180c2053017ae8cc3b6fc256a91c4)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/28208658964/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g9fh1445y6v6k5fsg8p9wdvr7vh4v9wf-python3.13-exa-py-2.14.0-dist \
  /nix/store/xsr4hkf4qfa4s6abxi6zbb4mz0n7dx4f-python3.14-exa-py-2.14.0-dist \
  /nix/store/90433zk1k4k9dz6rlj6gyn75hha8q4b3-python3.13-exa-py-2.14.0 \
  /nix/store/7k59g405bgpi1ilb8mdzs02bqx0np9jx-python3.14-exa-py-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g2snzjl7m86fj0n5nlj2zvqc4lfb28x8-python3.14-exa-py-2.14.0-dist \
  /nix/store/k83cyjnlc644qy46y8ickixyv15m21rs-python3.13-exa-py-2.14.0 \
  /nix/store/gvi4q3f5pb1yc7gb3cayg0yvb3fy4aii-python3.13-exa-py-2.14.0-dist \
  /nix/store/3immk69v46sv5hr76503fsqmzjgn936y-python3.14-exa-py-2.14.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8c098yzxr1al376rx5c8xigflgy2h65q-python3.14-exa-py-2.14.0 \
  /nix/store/dyri64jbd6as7bqbvm02myhhslzjp0k0-python3.13-exa-py-2.14.0-dist \
  /nix/store/ra900hssxngjsycdsfdnbkpm92vd5id5-python3.13-exa-py-2.14.0 \
  /nix/store/v5fmlrba1p1dcn6mqf1xkqrp86vn00bq-python3.14-exa-py-2.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/yjlqqlq8rxrxyg15z8ag71cjy279kw58-python3.14-exa-py-2.14.0-dist \
  /nix/store/4icp9pjdxswgyqd68754pgad5dnfhfxq-python3.13-exa-py-2.14.0 \
  /nix/store/r6vqzljn11rafb9fwc8l1dyd4na59li0-python3.13-exa-py-2.14.0-dist \
  /nix/store/fbh9v8ykp9318l0j6ncxz3ryn9xqf382-python3.14-exa-py-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python314Packages.exa-py

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python314Packages.exa-py

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python314Packages.exa-py

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python314Packages.exa-py
