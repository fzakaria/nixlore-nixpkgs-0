From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite-tools: add -lm to fix build with GCC 15
Date: Thu, 15 Jan 2026 09:34:54 +0000
Message-ID: <480305.c3753770903@nixpkgs.nixlore.dev>
In-Reply-To: <480305@nixpkgs.nixlore.dev>
References: <480305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480305#issuecomment-3753770903
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480305`
Commit: [`ddb9270a272d98ff9f8dbf085386f64b70a1e808`](https://github.com/NixOS/nixpkgs/commit/ddb9270a272d98ff9f8dbf085386f64b70a1e808) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddb9270a272d98ff9f8dbf085386f64b70a1e808..pull/480305/head))
Merge: [`b6649538eae2c2d969e643e8b36c845e52b2538b`](https://github.com/NixOS/nixpkgs/commit/b6649538eae2c2d969e643e8b36c845e52b2538b)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21025908066

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480305-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/ym2z208kq045n5dfnk1wxg18krh2pv94-spatialite-tools-5.1.0a
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480305-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/v8jyzij8wgs2xvkvcykalrm1ilbp0l5m-spatialite-tools-5.1.0a
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480305-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/6knv01b0xlvg6rxnp1zqcn0nqk6nfdlg-spatialite-tools-5.1.0a
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480305-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bcdk771cqz8k3d6fi7lyxzajm3nn2kly-spatialite-tools-5.1.0a
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spatialite-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spatialite-tools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- spatialite-tools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- spatialite-tools
