From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.aiopulsegrow: init at 25.12.6
Date: Mon, 12 Jan 2026 06:04:01 +0000
Message-ID: <479171.c3737009147@nixpkgs.nixlore.dev>
In-Reply-To: <479171@nixpkgs.nixlore.dev>
References: <479171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479171#issuecomment-3737009147
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479171`
Commit: [`b24ab0a6b9f86e2d05a67d1882b43460cc8c58ea`](https://github.com/NixOS/nixpkgs/commit/b24ab0a6b9f86e2d05a67d1882b43460cc8c58ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b24ab0a6b9f86e2d05a67d1882b43460cc8c58ea..pull/479171/head))
Merge: [`cf09a63a05b5a2eb378cde5694ba66c3c7bf407a`](https://github.com/NixOS/nixpkgs/commit/cf09a63a05b5a2eb378cde5694ba66c3c7bf407a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20907937683

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479171-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i072jlnxqvnxmiad9fc5m4bi04mm0i4j-python3.13-aiopulsegrow-25.12.6 \
  /nix/store/43vdgvgvxdp12zvr3bsr4wafpf6ici7z-python3.13-aiopulsegrow-25.12.6-dist \
  /nix/store/lxwllpn6kkap09z6rxxxmhvzf7vrw42y-python3.14-aiopulsegrow-25.12.6 \
  /nix/store/xyccp731ibc0qicy6nvjgv5r91yqj5zf-python3.14-aiopulsegrow-25.12.6-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479171-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/44sb2q7lfwgfj0nj9m24ylcah29mwl3w-python3.13-aiopulsegrow-25.12.6 \
  /nix/store/9l9vnhfan3rkzd6cn4pc9abzay9329ih-python3.13-aiopulsegrow-25.12.6-dist \
  /nix/store/65rk9gw8gq1y0z5jvn626fvyw6bx05vj-python3.14-aiopulsegrow-25.12.6 \
  /nix/store/rmarinhr7v29k1l1v1dbmgrzn44ynzcc-python3.14-aiopulsegrow-25.12.6-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479171-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xjg5gmj442vbp7a0jk267hfaiqidwn4q-python3.13-aiopulsegrow-25.12.6 \
  /nix/store/hcd5mcfp9dscfrcggidxn90dq7l01hiv-python3.13-aiopulsegrow-25.12.6-dist \
  /nix/store/y93f3cxwsfxnj1arhaklirs1wnin3c65-python3.14-aiopulsegrow-25.12.6 \
  /nix/store/0x36mj6fzzcri0vr2dscqmkaj69cnxfr-python3.14-aiopulsegrow-25.12.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479171-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nfjfcd2aw0zxwd5z9jk3xkjl4fp5rx0s-python3.13-aiopulsegrow-25.12.6 \
  /nix/store/m99gz82bsw3z7sfdvccqvv1xz0mkn7h0-python3.13-aiopulsegrow-25.12.6-dist \
  /nix/store/7q068wxvkx54nyb5cyigyrk7m6kbl5rn-python3.14-aiopulsegrow-25.12.6 \
  /nix/store/rxlckh8j1yclk4xlq3hf8f1qj91fqgbi-python3.14-aiopulsegrow-25.12.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aiopulsegrow
- python313Packages.aiopulsegrow.dist
- python314Packages.aiopulsegrow
- python314Packages.aiopulsegrow.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aiopulsegrow
- python313Packages.aiopulsegrow.dist
- python314Packages.aiopulsegrow
- python314Packages.aiopulsegrow.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.aiopulsegrow
- python313Packages.aiopulsegrow.dist
- python314Packages.aiopulsegrow
- python314Packages.aiopulsegrow.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.aiopulsegrow
- python313Packages.aiopulsegrow.dist
- python314Packages.aiopulsegrow
- python314Packages.aiopulsegrow.dist
