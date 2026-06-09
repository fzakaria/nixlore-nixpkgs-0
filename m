From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devin-cli: optimize update.sh, bump
Date: Tue, 09 Jun 2026 20:51:11 +0000
Message-ID: <529692.c4663901226@nixpkgs.nixlore.dev>
In-Reply-To: <529692@nixpkgs.nixlore.dev>
References: <529692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529692#issuecomment-4663901226
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529692`
Commit: [`08d6b5947a3234e8b4f881b3f3f8e8b935f724f8`](https://github.com/NixOS/nixpkgs/commit/08d6b5947a3234e8b4f881b3f3f8e8b935f724f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08d6b5947a3234e8b4f881b3f3f8e8b935f724f8..pull/529692/head))
Merge: [`9a9613d8e766fdf6a28098e171f34be6a0094dcc`](https://github.com/NixOS/nixpkgs/commit/9a9613d8e766fdf6a28098e171f34be6a0094dcc)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27234665260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529692-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5imqlsxj1xchgjidwg28dsn83l1nr84m-devin-cli-2026.5.26-8 \
  /nix/store/m38ax7vjd8rlrryk27nkkdsglg2vp7kj-devin-cli-2026.5.26-8-doc \
  /nix/store/3ryzmfk9drn3axv97cs7dcc1cd1inc4i-devin-cli-2026.5.26-8-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529692-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/274lka2v65kgd26n5svgw1grjlgcma4p-devin-cli-2026.5.26-8 \
  /nix/store/rv289ml3sysz25d3yp2x2fllrypd8ry7-devin-cli-2026.5.26-8-doc \
  /nix/store/p3rj090pg7xg2d2iy111y21bv4ijgrnv-devin-cli-2026.5.26-8-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529692-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y0hy546pn9wrn193v9yxy73xfyd0r7jw-devin-cli-2026.5.26-8 \
  /nix/store/dh4nliknq6xrwbsfdkqlm7slxhb2a4if-devin-cli-2026.5.26-8-doc \
  /nix/store/3s23fyal4h9ria2dvc5wagf1qy66z0j5-devin-cli-2026.5.26-8-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529692-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9208lg85l34m1x22hhac6i49f8hj7gqj-devin-cli-2026.5.26-8 \
  /nix/store/72wxk4aqz5gvw0bqx23qr0158ii6l6fn-devin-cli-2026.5.26-8-doc \
  /nix/store/n2wmcamp3sayhpmsc2xg99qaw6i4mg8p-devin-cli-2026.5.26-8-man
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
