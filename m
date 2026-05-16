From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: enable structuredAttrs
Date: Sat, 16 May 2026 09:24:49 +0000
Message-ID: <520755.c4466451712@nixpkgs.nixlore.dev>
In-Reply-To: <520755@nixpkgs.nixlore.dev>
References: <520755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520755#issuecomment-4466451712
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520755`
Commit: [`ad9c58bd1b1879a03e9ed896912725d0a1d293de`](https://github.com/NixOS/nixpkgs/commit/ad9c58bd1b1879a03e9ed896912725d0a1d293de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad9c58bd1b1879a03e9ed896912725d0a1d293de..pull/520755/head))
Merge: [`6241f4b4bda1d7675c0532d6a15711d178ba6173`](https://github.com/NixOS/nixpkgs/commit/6241f4b4bda1d7675c0532d6a15711d178ba6173)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957444462

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520755-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m6nw4ng0hvbvf3k7q8jfvywm8i63dc1n-comma-2.3.3 \
  /nix/store/0ly16r0b3sk9jjj6qq3p82zpy4z509nz-nix-index-0.1.10 \
  /nix/store/n31hfb724nciqclplmbnd23c39ha8pj6-nix-index-0.1.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520755-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wbldiajhkg89siks0777d1lflipdpl90-comma-2.3.3 \
  /nix/store/nj2867dylcnw1hvny4ka2ypzj23nvm2a-nix-index-0.1.10 \
  /nix/store/08cyxm4l56wfvgv505rw77895viysgip-nix-index-0.1.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520755-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7r13rkyv7mzgn0mv97plh1xylzzwik7f-comma-2.3.3 \
  /nix/store/13v8ri66cmamaaswnky0hklb62ywwfqy-nix-index-0.1.10 \
  /nix/store/b9jg09r614s374v2r839h2kw8ax6jh92-nix-index-0.1.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520755-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dzkwmzrv5lba3ww622sk93hi1qn0n9y8-comma-2.3.3 \
  /nix/store/w1ffid27gfidv732b6lz73y77q1s4pkj-nix-index-0.1.10 \
  /nix/store/xjn2qjfqzphqph2qz18iqb2g6jz96pqs-nix-index-0.1.10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped
