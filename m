From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy-gateway: init at 1.9.2
Date: Tue, 20 Oct 2026 02:42:20 +0000
Message-ID: <574248.c6282092389@nixpkgs.nixlore.dev>
In-Reply-To: <574248@nixpkgs.nixlore.dev>
References: <574248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574248#issuecomment-6282092389
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 574248`
Commit: [`734d202c00c7de7b83bba64a1d6c892999d39078`](https://github.com/NixOS/nixpkgs/commit/734d202c00c7de7b83bba64a1d6c892999d39078) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/734d202c00c7de7b83bba64a1d6c892999d39078..pull/574248/head))
Merge: [`cf78ea6cfe45600d2e80b1a9d7ce4985f105d71c`](https://github.com/NixOS/nixpkgs/commit/cf78ea6cfe45600d2e80b1a9d7ce4985f105d71c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/39359419173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l5bkdwd9s03byf5zpyva9vhwz9xny1b8-envoy-gateway-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wkplbj9gbiz3akfxyymbk7jngdky778k-envoy-gateway-1.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f80zbhk2926s1qgxcgh26ry76m45426v-envoy-gateway-1.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- envoy-gateway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- envoy-gateway

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- envoy-gateway
