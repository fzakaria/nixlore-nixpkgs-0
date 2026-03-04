From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.steampy: init at 1.2.1
Date: Wed, 04 Mar 2026 18:15:03 +0000
Message-ID: <490823.c3999285546@nixpkgs.nixlore.dev>
In-Reply-To: <490823@nixpkgs.nixlore.dev>
References: <490823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490823#issuecomment-3999285546
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490823`
Commit: [`60ec051313db441ba32d69cfa6fe042347017bd0`](https://github.com/NixOS/nixpkgs/commit/60ec051313db441ba32d69cfa6fe042347017bd0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60ec051313db441ba32d69cfa6fe042347017bd0..pull/490823/head))
Merge: [`fc34200d2d324b2243b41e7691e6fe49b0e8e609`](https://github.com/NixOS/nixpkgs/commit/fc34200d2d324b2243b41e7691e6fe49b0e8e609)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/22682678340

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490823-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mnnw1jdbpcj8bq14hqrps352jhv1k5gp-python3.13-steampy-1.2.1 \
  /nix/store/226ab4blavhpsiydfjzcb8ncfd4k78sx-python3.13-steampy-1.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490823-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s1ybyri4h5gy18n0abg64rpq5p7vmrd4-python3.13-steampy-1.2.1 \
  /nix/store/336f3f8l1shl5yx5bpx594sab422nr9m-python3.13-steampy-1.2.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490823-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8c7p1qrvaa1sz58wbsq9d4pgmjl8yvnr-python3.13-steampy-1.2.1 \
  /nix/store/g9fnvxays9nnfm5fkhxzbaclzshn37wi-python3.13-steampy-1.2.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490823-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l9lh5f2ny7q7r2cx94pzjlhzxdm5kqag-python3.13-steampy-1.2.1 \
  /nix/store/n068b892as49qfvnlxn2jsjsxr0cn826-python3.13-steampy-1.2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- steampy
- steampy.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- steampy
- steampy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- steampy
- steampy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- steampy
- steampy.dist
