From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustormy: init at 0.5.2
Date: Mon, 28 Sep 2026 00:48:57 +0000
Message-ID: <567704.c5861407866@nixpkgs.nixlore.dev>
In-Reply-To: <567704@nixpkgs.nixlore.dev>
References: <567704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567704#issuecomment-5861407866
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 567704`
Commit: [`44c43afccc3e7426045775614dcc2eccf82c7d5d`](https://github.com/NixOS/nixpkgs/commit/44c43afccc3e7426045775614dcc2eccf82c7d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44c43afccc3e7426045775614dcc2eccf82c7d5d..pull/567704/head))
Merge: [`c2cc83e6f83e8385c24d952a5754bfad151e266e`](https://github.com/NixOS/nixpkgs/commit/c2cc83e6f83e8385c24d952a5754bfad151e266e)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/36362931949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d7cmrnxp3rkdms5qrggl63scakwwmyhh-rustormy-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y8y8z6znb1lwscqz5ifxa5l95ycfr93s-rustormy-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6q54pwm1vmkpy2dnxsxqs24pyfpzpa43-rustormy-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustormy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustormy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustormy
