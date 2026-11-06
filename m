From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mergecal: 0.5.0 -> 0.6.1
Date: Fri, 06 Nov 2026 01:16:32 +0000
Message-ID: <583776.c6674003769@nixpkgs.nixlore.dev>
In-Reply-To: <583776@nixpkgs.nixlore.dev>
References: <583776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583776#issuecomment-6674003769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583776`
Commit: [`6b8db5d11423242578376279fb4b39edbee9fc46`](https://github.com/NixOS/nixpkgs/commit/6b8db5d11423242578376279fb4b39edbee9fc46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b8db5d11423242578376279fb4b39edbee9fc46..pull/583776/head))
Merge: [`056a5ee3c701c2958c984351adcb17bfeb6c0e43`](https://github.com/NixOS/nixpkgs/commit/056a5ee3c701c2958c984351adcb17bfeb6c0e43)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141202736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9q0w2321zfv29pyy2xr9550vlwm91ls-python3.13-mergecal-0.6.1 \
  /nix/store/akcqjy0yk0zpd83jgpq5d486hqv41178-python3.13-mergecal-0.6.1-dist \
  /nix/store/w8i2b6j34pjd9vwyc7da9icc4myjxg4s-open-web-calendar-1.51 \
  /nix/store/klywv4pw5gwx4x92860x39cvm6q9hq6j-python3.14-mergecal-0.6.1-dist \
  /nix/store/vy7py86avg9b4gmmxni92q1vdbvix1bl-open-web-calendar-1.51-dist \
  /nix/store/6b2rwmsi4zss36myzaiqdi4yrpcnlgvw-python3.14-mergecal-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s5k4fjdbamacli7649hq2q1x12kjkbmx-python3.13-mergecal-0.6.1 \
  /nix/store/62jlx9xjk064cmj8771f46dch7ki2lfv-open-web-calendar-1.51 \
  /nix/store/2mv7ck5a4a6ndgi9ckh1rhdb4yg3niv2-open-web-calendar-1.51-dist \
  /nix/store/wx20zni6wwwh12k7x33mx3q1y8dnq4q4-python3.13-mergecal-0.6.1-dist \
  /nix/store/hrgqb72h4g4y436i0nhh16k43mbaz8yv-python3.14-mergecal-0.6.1-dist \
  /nix/store/ijnyc7y9pkwsfr811cljy0wc60srcpb7-python3.14-mergecal-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j54qznk3n4y7afcv4hwx54jzxvv70z64-python3.13-mergecal-0.6.1 \
  /nix/store/xcs6fvxpzp1nr6nvw4zb93pyqm55wd90-python3.13-mergecal-0.6.1-dist \
  /nix/store/l3z46sgjsz63ig0r58i57glggf277vlg-python3.14-mergecal-0.6.1-dist \
  /nix/store/jd2xj5bj678hbbfh8szcz6kw7y0w03v8-python3.14-mergecal-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mergecal
- python313Packages.mergecal
- open-web-calendar

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mergecal
- python313Packages.mergecal
- open-web-calendar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mergecal
- python314Packages.mergecal
