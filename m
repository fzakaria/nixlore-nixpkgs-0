From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devin-cli: init at 2026.5.6-8
Date: Sun, 17 May 2026 07:46:32 +0000
Message-ID: <521115.c4469805195@nixpkgs.nixlore.dev>
In-Reply-To: <521115@nixpkgs.nixlore.dev>
References: <521115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521115#issuecomment-4469805195
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521115`
Commit: [`8c23a814c0e76cd2c8bcfbae4e70cfd0bf4349bd`](https://github.com/NixOS/nixpkgs/commit/8c23a814c0e76cd2c8bcfbae4e70cfd0bf4349bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c23a814c0e76cd2c8bcfbae4e70cfd0bf4349bd..pull/521115/head))
Merge: [`f477b8335a45cf3ea0aa5dabe7a666a2cd7a389b`](https://github.com/NixOS/nixpkgs/commit/f477b8335a45cf3ea0aa5dabe7a666a2cd7a389b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25984892205

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521115-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cxpw3agq0daxqii3afwrxx8ilwj65m9i-devin-cli-2026.5.6-8 \
  /nix/store/07n5rvpw3k4h2wr3ds9sy9rlpdzkchmg-devin-cli-2026.5.6-8-doc \
  /nix/store/vgzbb1gk9vscpfkdx44c514i9rn7y1j0-devin-cli-2026.5.6-8-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521115-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2fvnfm5rk0m04zyvk9ic8w930yinvijr-devin-cli-2026.5.6-8 \
  /nix/store/2s2jwrwaw826ll5s77ss9nifr73pcysd-devin-cli-2026.5.6-8-doc \
  /nix/store/2ni2v38czpkrldwda6vkzxffrhzxd6j5-devin-cli-2026.5.6-8-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521115-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fh6nl6dpr0anw0l7m62avl65267hkm8a-devin-cli-2026.5.6-8 \
  /nix/store/w6zgkd2y1xmb4bpkrlcqa3drh9d82vya-devin-cli-2026.5.6-8-doc \
  /nix/store/jy22p1rakndc1iw0q862zw3anspi179l-devin-cli-2026.5.6-8-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521115-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j18dsah45bzqlwbpqmxy6z9ibqilxn2q-devin-cli-2026.5.6-8 \
  /nix/store/arki3rk58bga8r8y68innms06d7i06d8-devin-cli-2026.5.6-8-doc \
  /nix/store/3gfr7p02sqg2a5qndjbc7c9009wx1ha0-devin-cli-2026.5.6-8-man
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
