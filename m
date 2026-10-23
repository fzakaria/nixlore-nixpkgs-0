From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwbxml: modernize
Date: Fri, 23 Oct 2026 04:31:49 +0000
Message-ID: <570048.c6357429706@nixpkgs.nixlore.dev>
In-Reply-To: <570048@nixpkgs.nixlore.dev>
References: <570048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570048#issuecomment-6357429706
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 570048`
Commit: [`7e95ea2bb49a83efd9b0c56068fd2df2835134f3`](https://github.com/NixOS/nixpkgs/commit/7e95ea2bb49a83efd9b0c56068fd2df2835134f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e95ea2bb49a83efd9b0c56068fd2df2835134f3..pull/570048/head))
Merge: [`3f94493675c3778ac618eb57c7fcff72cb0a4551`](https://github.com/NixOS/nixpkgs/commit/3f94493675c3778ac618eb57c7fcff72cb0a4551)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/39900311312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4wcyd3m1qyp5l9pa997sglv2b6lsvnnw-libwbxml-0.11.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/06bcnp3nrdifi6y4xyadx2f2knwpqk6m-libwbxml-0.11.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pn2hbk7hvfqf756wqfgvz2m2k89h34f8-libwbxml-0.11.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libwbxml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libwbxml

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libwbxml
