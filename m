From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: 0.19.0 -> 0.21.0
Date: Tue, 18 Nov 2025 22:11:05 +0000
Message-ID: <463008.c3549637810@nixpkgs.nixlore.dev>
In-Reply-To: <463008@nixpkgs.nixlore.dev>
References: <463008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463008#issuecomment-3549637810
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463008`
Commit: [`12ea0022edab10807eea4ed8fd8b76f262bee2da`](https://github.com/NixOS/nixpkgs/commit/12ea0022edab10807eea4ed8fd8b76f262bee2da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12ea0022edab10807eea4ed8fd8b76f262bee2da..pull/463008/head))
Merge: [`0f5de5a2bb84b5d00618f5d425412791d925b9cf`](https://github.com/NixOS/nixpkgs/commit/0f5de5a2bb84b5d00618f5d425412791d925b9cf)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19481842090

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463008-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y100d98wjicjs4gbamqac30x6six8kh5-python3.12-pydo-0.21.0 \
  /nix/store/wmks6b1mp4lyambfr6s9kwc52zwxl4lv-python3.12-pydo-0.21.0-dist \
  /nix/store/pkwp4bh0m7yim3qd3xkxjdqcm1vxg4sy-python3.13-pydo-0.21.0 \
  /nix/store/m7m2v9q61q0r2fwpx84gh7ycbx8xm9qm-python3.13-pydo-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463008-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6bcq3p1gbwv8fnn227winabzxn1gj9sq-python3.12-pydo-0.21.0 \
  /nix/store/ihi0iqp1wi4zywddyxbzb4fb0d4z8ndx-python3.12-pydo-0.21.0-dist \
  /nix/store/ydzapx4qx6jjirl1cqvay8lshm6djvm6-python3.13-pydo-0.21.0 \
  /nix/store/3fmckw6s2q0fb7r9cf2zb9mm87cb11ap-python3.13-pydo-0.21.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463008-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6l3kqc1flpnca7yk92wzp6hinna5qxc3-python3.12-pydo-0.21.0 \
  /nix/store/6fm7rycv5w4g27r6z7ccmgzqbjfsg1ld-python3.12-pydo-0.21.0-dist \
  /nix/store/3j8dy4nqj8ibbpkqcx7ilcw18qjsy02k-python3.13-pydo-0.21.0 \
  /nix/store/ygf8sfvnn1ig3mi7w6s6g8fbp523llh6-python3.13-pydo-0.21.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463008-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ls0appnndayyv3dbf7byin96zfb998p4-python3.12-pydo-0.21.0 \
  /nix/store/apahbk93ada61c68cck2dh9039nkgaip-python3.12-pydo-0.21.0-dist \
  /nix/store/8xbg5ph7k13cyayj640cv83lfm479gkb-python3.13-pydo-0.21.0 \
  /nix/store/n7lkqn165aw8crdd1nl5crqvr2cqcpfa-python3.13-pydo-0.21.0-dist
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
