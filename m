From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: modernize
Date: Sat, 16 May 2026 08:40:01 +0000
Message-ID: <520741.c4466351208@nixpkgs.nixlore.dev>
In-Reply-To: <520741@nixpkgs.nixlore.dev>
References: <520741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520741#issuecomment-4466351208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520741`
Commit: [`ff077f3548a2936543586e87f11593460cebd05b`](https://github.com/NixOS/nixpkgs/commit/ff077f3548a2936543586e87f11593460cebd05b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff077f3548a2936543586e87f11593460cebd05b..pull/520741/head))
Merge: [`28fc4cf54872be7a69cd44e786ba98693f394b9a`](https://github.com/NixOS/nixpkgs/commit/28fc4cf54872be7a69cd44e786ba98693f394b9a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957435259

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520741-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fsnfa4jp03n25gkzfch505wddyy8fxcr-comma-2.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520741-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s0g7yih3pdpx9jj4z3rchrl5vn9cgpsg-comma-2.3.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520741-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3lm7bf7prbdhz90h1h3xgl8q0v3vcvmb-comma-2.3.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520741-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wbw6pvqk8xlz45fl0c0df982ynj8bbjq-comma-2.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comma

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- comma

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- comma
