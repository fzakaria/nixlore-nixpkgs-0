From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: modernize
Date: Sat, 16 May 2026 08:53:50 +0000
Message-ID: <520746.c4466390016@nixpkgs.nixlore.dev>
In-Reply-To: <520746@nixpkgs.nixlore.dev>
References: <520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520746#issuecomment-4466390016
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520746`
Commit: [`9c0002a6563256317002ea8cda5692d3ca4489a1`](https://github.com/NixOS/nixpkgs/commit/9c0002a6563256317002ea8cda5692d3ca4489a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c0002a6563256317002ea8cda5692d3ca4489a1..pull/520746/head))
Merge: [`ac18d99b1f3da1040c99043e687c81c2fa50c068`](https://github.com/NixOS/nixpkgs/commit/ac18d99b1f3da1040c99043e687c81c2fa50c068)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957438420

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520746-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/af21kid10fl9fkhymhv5p83jgmw7q3l3-eza-0.23.4 \
  /nix/store/7i6w644zwfbrwcni9rmvq1jw604wdnhh-eza-0.23.4-man \
  /nix/store/aykg0wkmngq3xli42jpksry5l41wlrr8-fzf-preview-0-unstable-2026-02-22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520746-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m3bs6xpc10x9pj2bwjc5rw6spwvyjiq8-eza-0.23.4 \
  /nix/store/0vpfw7xz7yhfraacflvaqj4wyy9y3qiz-eza-0.23.4-man \
  /nix/store/1y09fk8yp8wwnqrmk4msqb59fnv4r95v-fzf-preview-0-unstable-2026-02-22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520746-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w6j1ri83khi40jxvk4y8a3nchw0c1cv0-eza-0.23.4 \
  /nix/store/mfwyhm04df29fg3h5fqf1wfpkpqzf4dq-eza-0.23.4-man \
  /nix/store/gcfqvb3j3q7aaakmf1g3r85wmclvyd4g-fzf-preview-0-unstable-2026-02-22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520746-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vnab72a1v4gsnkxhw06208szkqafdn44-eza-0.23.4 \
  /nix/store/qgqwccmwn1wjp4lnvlw2vyqhpacd9i0k-eza-0.23.4-man \
  /nix/store/jlq8mkzngvra2113b6361hsg8z8byk5b-fzf-preview-0-unstable-2026-02-22
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- eza
- eza.man
- fzf-preview

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- eza
- eza.man
- fzf-preview

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- eza
- eza.man
- fzf-preview

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- eza
- eza.man
- fzf-preview
