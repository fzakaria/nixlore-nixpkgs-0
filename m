From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: 0.17.0 -> 0.18.0
Date: Tue, 30 Dec 2025 01:28:49 +0000
Message-ID: <467671.c3697998887@nixpkgs.nixlore.dev>
In-Reply-To: <467671@nixpkgs.nixlore.dev>
References: <467671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467671#issuecomment-3697998887
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467671`
Commit: [`da8f43424cf5655035d7f76e8ead71477dc9a0ff`](https://github.com/NixOS/nixpkgs/commit/da8f43424cf5655035d7f76e8ead71477dc9a0ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da8f43424cf5655035d7f76e8ead71477dc9a0ff..pull/467671/head))
Merge: [`1ef4c15ab9559f83a730edd7bc464ffb89f47bd3`](https://github.com/NixOS/nixpkgs/commit/1ef4c15ab9559f83a730edd7bc464ffb89f47bd3)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20586391751

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467671-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0qrhrxar7cah5znfdlmcr2183srqmlw1-ocaml5.3.0-smtml-0.18.0 \
  /nix/store/rihnvvpq88aswlzc0micwhf278xp94qj-ocaml5.3.0-owi-0.2-unstable-2025-12-22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467671-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/q6qgb5a0ipcqm7nmh8pfq20dgfpcvmjx-ocaml5.3.0-smtml-0.18.0 \
  /nix/store/k9v6nqiqran33l9is0xn1h7z9xnw0p5r-ocaml5.3.0-owi-0.2-unstable-2025-12-22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467671-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j03p2djlhi3cagjsvjbmyjkj3wkg1yj1-ocaml5.3.0-smtml-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467671-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fq7j80yfqyzjjr23hwy8ddvddzvcjjpz-ocaml5.3.0-smtml-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.smtml
- owi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.smtml
- owi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.smtml

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.smtml
