From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdrangel: 7.22.9 -> 7.27.1, satisfy more optional dependencies
Date: Mon, 06 Jul 2026 18:10:50 +0000
Message-ID: <539009.c4896128777@nixpkgs.nixlore.dev>
In-Reply-To: <539009@nixpkgs.nixlore.dev>
References: <539009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539009#issuecomment-4896128777
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539009`
Commit: [`bc91f4e2fca20088b35d9efb4bd6bad636d9a688`](https://github.com/NixOS/nixpkgs/commit/bc91f4e2fca20088b35d9efb4bd6bad636d9a688) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc91f4e2fca20088b35d9efb4bd6bad636d9a688..pull/539009/head))
Merge: [`66059b60d3ea769a083a2f096cec43f2b12e3f39`](https://github.com/NixOS/nixpkgs/commit/66059b60d3ea769a083a2f096cec43f2b12e3f39)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/28809080665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/93mpsv0yp816axn79kbiw32qd48zldql-sdrangel-7.27.1 \
  /nix/store/fmjf654vilyrds3r2s7pb9ji5hrrl0ph-ggmorse-0.1.0-unstable-2024-05-31 \
  /nix/store/j8m5b40aqn782l7ggcxibcy50rdgvqnz-inmarsatc-0-unstable-2023-07-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ssd94iiv4z796dsvf7s6crw38g6kln5h-sdrangel-7.27.1 \
  /nix/store/axnswvsf352sylilb15g2qkbgjsvswgg-ggmorse-0.1.0-unstable-2024-05-31 \
  /nix/store/avxjriwdl4294k1jccf62mhm0v92kkrp-inmarsatc-0-unstable-2023-07-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/wx6hn2h5rahcdh129s47237ij0c21v8k-ggmorse-0.1.0-unstable-2024-05-31
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ggmorse
- inmarsatc
- sdrangel

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ggmorse
- inmarsatc
- sdrangel

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- inmarsatc
- sdrangel

  :white_check_mark: 1 package built:

- ggmorse
