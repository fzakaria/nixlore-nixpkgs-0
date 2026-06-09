From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-cli: cleanup derivation
Date: Tue, 09 Jun 2026 00:18:09 +0000
Message-ID: <529709.c4654737568@nixpkgs.nixlore.dev>
In-Reply-To: <529709@nixpkgs.nixlore.dev>
References: <529709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529709#issuecomment-4654737568
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529709`
Commit: [`c1aabb026d7e1dc6bd4209ab26fa2193a47a7057`](https://github.com/NixOS/nixpkgs/commit/c1aabb026d7e1dc6bd4209ab26fa2193a47a7057) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1aabb026d7e1dc6bd4209ab26fa2193a47a7057..pull/529709/head))
Merge: [`ca2b737332028db66aecc7913b2b9a4baafb814c`](https://github.com/NixOS/nixpkgs/commit/ca2b737332028db66aecc7913b2b9a4baafb814c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27175168074

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529709-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jsbnm37w3xa9vf3b2r0sl21g1ipk8i07-devin-cli-2026.5.26-6 \
  /nix/store/j4ln0b18bca6m2l3md3mrci20hslcrbi-devin-cli-2026.5.26-6-doc \
  /nix/store/2lfpwgixxrrzjrff4r8lqiqca8134bid-devin-cli-2026.5.26-6-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529709-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/yjaryll6a4ccsxs8v77hc20a7hsj54h1-devin-cli-2026.5.26-6 \
  /nix/store/znkrdzywcp9nxd2jb5nwv55vx3rnb6cp-devin-cli-2026.5.26-6-doc \
  /nix/store/hqvql01sgslr707w611033xhx8dkgzbc-devin-cli-2026.5.26-6-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529709-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/57b08cxp05sggb8z3089f2ms3ss5khls-devin-cli-2026.5.26-6 \
  /nix/store/3pljjaiaa5g333r0228kj52b4iji1ga2-devin-cli-2026.5.26-6-doc \
  /nix/store/h4yqdh16rlwm4wna00wkcyhqjmr3xx80-devin-cli-2026.5.26-6-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529709-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jyx4mggjcs8j8ckxjvl05dxqn7fiy82l-devin-cli-2026.5.26-6 \
  /nix/store/18xbv6dh08984fyx8d7qhahb4wnz4vjk-devin-cli-2026.5.26-6-doc \
  /nix/store/c27l8b2mr9bgx8jzvp9lf3sqx2whqrc4-devin-cli-2026.5.26-6-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- devin-cli
- devin-cli.doc
- devin-cli.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- devin-cli
- devin-cli.doc
- devin-cli.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- devin-cli
- devin-cli.doc
- devin-cli.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- devin-cli
- devin-cli.doc
- devin-cli.man
