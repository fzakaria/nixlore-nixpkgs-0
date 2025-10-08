From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: init at 0.17.0
Date: Wed, 08 Oct 2025 04:33:17 +0000
Message-ID: <449765.c3379532703@nixpkgs.nixlore.dev>
In-Reply-To: <449765@nixpkgs.nixlore.dev>
References: <449765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449765#issuecomment-3379532703
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449765`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18333673971

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449765-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2px9sbv0llqn88inv0w10hq4gb4yvc9m-python3.12-pydo-0.17.0 \
  /nix/store/fy2078wq9yxk2p423azcrhi1i6sg1jmm-python3.12-pydo-0.17.0-dist \
  /nix/store/3x5sxbbjyidj3yw7c6y3dgr7djfm8pvs-python3.13-pydo-0.17.0 \
  /nix/store/xdbpv45ip1cw6wwms4y39kdgrwzjcn12-python3.13-pydo-0.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449765-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kyawvjh17irpgpkd0yqppyzm8pbx1f8p-python3.12-pydo-0.17.0 \
  /nix/store/cqr9gmf6lw7fp13gigzjaqr65r88if1z-python3.12-pydo-0.17.0-dist \
  /nix/store/as8fzgi9k7m18fr67w0qny9bfmha1y4b-python3.13-pydo-0.17.0 \
  /nix/store/i9rlpcci4y8gnj50cajsz23pqax5di2x-python3.13-pydo-0.17.0-dist
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist
