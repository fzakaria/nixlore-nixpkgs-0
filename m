From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-cli: 2026.5.26-8 -> 2026.7.16
Date: Wed, 17 Jun 2026 16:29:40 +0000
Message-ID: <532703.c4732855067@nixpkgs.nixlore.dev>
In-Reply-To: <532703@nixpkgs.nixlore.dev>
References: <532703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532703#issuecomment-4732855067
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532703`
Commit: [`974ab2920d48735062a0c51e4b589427b6e812ee`](https://github.com/NixOS/nixpkgs/commit/974ab2920d48735062a0c51e4b589427b6e812ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/974ab2920d48735062a0c51e4b589427b6e812ee..pull/532703/head))
Merge: [`fc280689a86442abd6b201a863e02554ce932af7`](https://github.com/NixOS/nixpkgs/commit/fc280689a86442abd6b201a863e02554ce932af7)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27703663265

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532703-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gaphqfka414im1idn52rlp2kj3hh8kc8-devin-cli-2026.7.16 \
  /nix/store/xyd6qbr56627dqwi5rkxw0pg2wfbc7sr-devin-cli-2026.7.16-doc \
  /nix/store/rva2733rxnqv9rnp38jrn5k8dwzz8vp0-devin-cli-2026.7.16-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532703-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/iq5x6si4z9ri252sy6mmqjd1q1f9y4hk-devin-cli-2026.7.16 \
  /nix/store/zmz47j3g1y25l7prbr9c52lhxn3mv03l-devin-cli-2026.7.16-doc \
  /nix/store/ix33a2vzn4lgqa1b56b7f8fkskpwzbyc-devin-cli-2026.7.16-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532703-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j1qg96akbgrnviym5l9sicbym8p91xjb-devin-cli-2026.7.16 \
  /nix/store/3wiqpz5w3pg5vkrzlhxkav0654mspqfi-devin-cli-2026.7.16-doc \
  /nix/store/jk8bffal1k8xj5r71by92v775zsn2401-devin-cli-2026.7.16-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532703-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5ky725mc15kwy9ayhkd7drc1ganbf3xg-devin-cli-2026.7.16 \
  /nix/store/nr5bbg0sdm4cqszc3pn1s7lk03m3v752-devin-cli-2026.7.16-doc \
  /nix/store/nk0c4jr8rz9mc8340aidm72ix74bs7yr-devin-cli-2026.7.16-man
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
