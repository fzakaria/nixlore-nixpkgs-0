From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 6.0 -> 6.2
Date: Tue, 20 Oct 2026 06:06:55 +0000
Message-ID: <574555.c6284587329@nixpkgs.nixlore.dev>
In-Reply-To: <574555@nixpkgs.nixlore.dev>
References: <574555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574555#issuecomment-6284587329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574555`
Commit: [`f9f3703e39bba3e7de9d291cb84b2c20ff26d8cd`](https://github.com/NixOS/nixpkgs/commit/f9f3703e39bba3e7de9d291cb84b2c20ff26d8cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9f3703e39bba3e7de9d291cb84b2c20ff26d8cd..pull/574555/head))
Merge: [`7924ea095bbf6bbcfcafdba25f8e823955ce21c7`](https://github.com/NixOS/nixpkgs/commit/7924ea095bbf6bbcfcafdba25f8e823955ce21c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39377766750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls32bxj9390336znfbfxksgwgvlmsq09-python3.13-raylib-6.0.1.0-dist \
  /nix/store/h191h1jmp28nh78pl8572p695jvsy18x-snekim-1.2.0 \
  /nix/store/f5rmsy5kwa4nl3y3vx0996sidymmagi3-python3.14-raylib-6.0.1.0-dist \
  /nix/store/q4mdqn66vxjsva1r0pjpacjv3lblkxs8-python3.13-raylib-6.0.1.0 \
  /nix/store/6nrqi5p9h8n55gay4rnllnsrdbdw0x14-python3.14-raylib-6.0.1.0 \
  /nix/store/azx3lq05qm6r2qdzxi2zikq8h88nfdzw-eepers-1.3 \
  /nix/store/ihn2yqqnqdv0khlppqsdfkqc1dry377x-chicken-raylib-1.3.0 \
  /nix/store/lpzpi4rcdi8ri68dyav5nsmdfkzdpr7k-raylib-6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ca2kvp2dcfik002gk79j8gwdrar11b10-chicken-raylib-1.3.0 \
  /nix/store/lcwpwa3j0bvd37axn8376szldfpxwb3x-eepers-1.3 \
  /nix/store/wds6b8y4bd3199ap84kkg5hzf3qmpdp8-python3.13-raylib-6.0.1.0-dist \
  /nix/store/28l6xrdc7kmxxivds6z1dah9ns4ywpz7-python3.14-raylib-6.0.1.0-dist \
  /nix/store/bfrbbfv5xml05bxyh1cqwss61739f982-python3.14-raylib-6.0.1.0 \
  /nix/store/njiww8s52glpz880di2xs1rhp9k59v1k-python3.13-raylib-6.0.1.0 \
  /nix/store/zi95fyqcvg0hkr5c126fc71kbyydqyf4-snekim-1.2.0 \
  /nix/store/xmwz7h99l831ir2zmzrf0kbwfrjllmp4-raylib-6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fyr0v7bxab5kq6wxg18skii155x37wfx-chicken-raylib-1.3.0 \
  /nix/store/axjbs7rzvzfgda9k1cr3wwc9x8rdllmp-snekim-1.2.0 \
  /nix/store/jl0n346l10wqspvjg5h11mvd18zr29rq-eepers-1.3 \
  /nix/store/nc75fimmk5m53kk799bm0jlqsv5sf5wl-raylib-6.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- raylib-games

  :white_check_mark: 6 packages built:

- eepers
- chickenPackages_5.chickenEggs.raylib
- raylib
- snekim
- python314Packages.raylib
- python313Packages.raylib

---
### `aarch64-linux`

  :x: 1 package failed to build:

- raylib-games

  :white_check_mark: 6 packages built:

- eepers
- python314Packages.raylib
- raylib
- python313Packages.raylib
- snekim
- chickenPackages_5.chickenEggs.raylib

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.raylib
- python314Packages.raylib
- raylib-games

  :white_check_mark: 4 packages built:

- chickenPackages_5.chickenEggs.raylib
- eepers
- raylib
- snekim
