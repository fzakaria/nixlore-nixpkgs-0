From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: 0.21.0 -> 0.22.0
Date: Sun, 14 Dec 2025 17:11:10 +0000
Message-ID: <470756.c3651690014@nixpkgs.nixlore.dev>
In-Reply-To: <470756@nixpkgs.nixlore.dev>
References: <470756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470756#issuecomment-3651690014
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470756`
Commit: [`04f846f0aede852b9dcee54cfe0db8561bb3d677`](https://github.com/NixOS/nixpkgs/commit/04f846f0aede852b9dcee54cfe0db8561bb3d677) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04f846f0aede852b9dcee54cfe0db8561bb3d677..pull/470756/head))
Merge: [`099782bf35fcb4b9118429245e089a8364fba916`](https://github.com/NixOS/nixpkgs/commit/099782bf35fcb4b9118429245e089a8364fba916)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20211218718

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470756-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/h9qrg79w1c94c2qnwszxip8c9gk1fv70-python3.12-pydo-0.22.0 \
  /nix/store/6mz9qq1icdvgxkibi00j5nyksb8vjcw8-python3.12-pydo-0.22.0-dist \
  /nix/store/f35b5a2d3bf2kasv4bbshq96y82mmym5-python3.13-pydo-0.22.0 \
  /nix/store/r254zq84vbxpgrg5ri9sihl2cc8hvdgx-python3.13-pydo-0.22.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470756-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d9ahrzclhcc92b05m0gafhj1f8q29l57-python3.12-pydo-0.22.0 \
  /nix/store/mvih9v91ncjv2f31nbrvvlvpysz8r30m-python3.12-pydo-0.22.0-dist \
  /nix/store/wihvn2g4mxf7z35jhfsrbyn6nazi7p96-python3.13-pydo-0.22.0 \
  /nix/store/218vl1biihx42n8y35x8pimfgq88bz5s-python3.13-pydo-0.22.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470756-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i187pyd0lcyjqj0r857wkky2mwf1qann-python3.12-pydo-0.22.0 \
  /nix/store/cwcbgmil0b738x02xsrva4hh9x80ym18-python3.12-pydo-0.22.0-dist \
  /nix/store/3kxcpncsav9f3a4hrwvcfnc747s702w8-python3.13-pydo-0.22.0 \
  /nix/store/hmvjg9az7gjvkkmnxzmf29sqd0qm03gg-python3.13-pydo-0.22.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470756-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1136l8b81cgr1wnh7pb3354n2bw1x9lz-python3.12-pydo-0.22.0 \
  /nix/store/3f9p0hkjzk8j5q3dg6mww7w9m9c289xv-python3.12-pydo-0.22.0-dist \
  /nix/store/agfmipdln3wc0si9jgq0kam0bdw2lwga-python3.13-pydo-0.22.0 \
  /nix/store/6dzpx7njqjy0w03mxmgn9fmji8mscyap-python3.13-pydo-0.22.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.pydo
- python312Packages.pydo.dist
- python313Packages.pydo
- python313Packages.pydo.dist
