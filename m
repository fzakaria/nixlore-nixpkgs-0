From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkrlv2: fix cmake 4 build, modernize
Date: Sun, 19 Oct 2025 22:14:54 +0000
Message-ID: <453626.c3420002597@nixpkgs.nixlore.dev>
In-Reply-To: <453626@nixpkgs.nixlore.dev>
References: <453626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453626#issuecomment-3420002597
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453626`
Commit: [`c28b163fb5690502c383c71ef82fd0e206513485`](https://github.com/NixOS/nixpkgs/commit/c28b163fb5690502c383c71ef82fd0e206513485) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c28b163fb5690502c383c71ef82fd0e206513485..pull/453626/head))
Merge: [`78a3aaf832402a59ae768e921d7f5b90b7607a0d`](https://github.com/NixOS/nixpkgs/commit/78a3aaf832402a59ae768e921d7f5b90b7607a0d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18636745125

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nb62icwxdkhikmz6ffpqd3q536ndskhk-rkrlv2-beta_3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ml5vnjjwik3n8qyfbj4wbxazs5s67gh4-rkrlv2-beta_3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rkrlv2

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rkrlv2

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
