From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: modernize, bump
Date: Wed, 26 Nov 2025 21:26:19 +0000
Message-ID: <453117.c3583262692@nixpkgs.nixlore.dev>
In-Reply-To: <453117@nixpkgs.nixlore.dev>
References: <453117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453117#issuecomment-3583262692
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453117`
Commit: [`3f3d21062868a485474a5fb584d6325da9d23c0b`](https://github.com/NixOS/nixpkgs/commit/3f3d21062868a485474a5fb584d6325da9d23c0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f3d21062868a485474a5fb584d6325da9d23c0b..pull/453117/head))
Merge: [`f63fdc1e01ff077272d51c0b2cb2558a17d2b502`](https://github.com/NixOS/nixpkgs/commit/f63fdc1e01ff077272d51c0b2cb2558a17d2b502)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19714529841

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453117-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/68dc39fy15w84c7wmcnlqcaw2a8rgbpy-swiftformat-0.58.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453117-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/h2nyhrr1lyjvkmpkjh6x713mw8g9mjj1-swiftformat-0.58.5
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- swiftformat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- swiftformat

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- swiftformat
