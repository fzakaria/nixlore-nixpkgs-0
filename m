From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-cli: modernize
Date: Thu, 20 Aug 2026 04:51:44 +0000
Message-ID: <554574.c5351515189@nixpkgs.nixlore.dev>
In-Reply-To: <554574@nixpkgs.nixlore.dev>
References: <554574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554574#issuecomment-5351515189
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554574`
Commit: [`c7bebb5ad92becb2de4ea1a92013b83d9deca042`](https://github.com/NixOS/nixpkgs/commit/c7bebb5ad92becb2de4ea1a92013b83d9deca042) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7bebb5ad92becb2de4ea1a92013b83d9deca042..pull/554574/head))
Merge: [`7ab5c6e82ba5c5e81a572d9233aa59ba4653b854`](https://github.com/NixOS/nixpkgs/commit/7ab5c6e82ba5c5e81a572d9233aa59ba4653b854)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332464247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4x9y0mvih1xn53dvk01hvhl1xgqpcj2r-livekit-cli-2.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w5r4k99p3xszkpyb33dlkw8lk5jazli1-livekit-cli-2.18.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/a7yrkapblh6aw7ccjyssr0yz0rwny4f1-livekit-cli-2.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- livekit-cli
