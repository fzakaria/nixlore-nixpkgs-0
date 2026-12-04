From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] gradient: 2.0.1 -> 2.1.1
Date: Fri, 04 Dec 2026 03:42:33 +0000
Message-ID: <597147.c7400366720@nixpkgs.nixlore.dev>
In-Reply-To: <597147@nixpkgs.nixlore.dev>
References: <597147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597147#issuecomment-7400366720
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 597147`
Commit: [`7c6b5bbe9e67a4da7ecbc0628773feaecb3f980e`](https://github.com/NixOS/nixpkgs/commit/7c6b5bbe9e67a4da7ecbc0628773feaecb3f980e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c6b5bbe9e67a4da7ecbc0628773feaecb3f980e..pull/597147/head))
Merge: [`408f2a0a9e3d6ab36fbce02020faed88e8e04680`](https://github.com/NixOS/nixpkgs/commit/408f2a0a9e3d6ab36fbce02020faed88e8e04680)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/47244817191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/jp1cw8i63jk3h6z3swizh7pzpmf7ijdb-gradient-cli-2.1.1 \
  /nix/store/d4djqz7f58yykkdcjlmc71vs7lmiqgl0-gradient-frontend-2.1.1 \
  /nix/store/zlaaknkpx2666lcc59y3c5cjqdf0c5pz-gradient-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6x19y47832hjkmykh7xi6rk1r2dq69bi-gradient-2.1.1 \
  /nix/store/gb2vfacc3xclia3nixrlghplwc6v5ffy-gradient-cli-2.1.1 \
  /nix/store/hl9mvvp2ld80pcx2qkmrdgjp2zx3hi98-gradient-frontend-2.1.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- gradient
- gradient-cli
- gradient-frontend

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- gradient
- gradient-cli
- gradient-frontend
