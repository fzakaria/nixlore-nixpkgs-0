From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Thu, 27 Aug 2026 14:19:38 +0000
Message-ID: <557061.c5440488011@nixpkgs.nixlore.dev>
In-Reply-To: <557061@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#issuecomment-5440488011
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557061`
Commit: [`e15acc88a10423e6e437e14c42a9a0d1d3ba6126`](https://github.com/NixOS/nixpkgs/commit/e15acc88a10423e6e437e14c42a9a0d1d3ba6126) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e15acc88a10423e6e437e14c42a9a0d1d3ba6126..pull/557061/head))
Merge: [`60f3e598a6e08b154d46b53584b55dff41b2c753`](https://github.com/NixOS/nixpkgs/commit/60f3e598a6e08b154d46b53584b55dff41b2c753)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/33081025703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6sdr02y7jklicxhbrwri02fv6jldf6sz-pnut-1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6lr0ks6dxgzk42n9gqicy57s66sz3r3p-pnut-1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pnut

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pnut
