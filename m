From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-pkl: 0.20.0-unstable-2026-03-27 -> 0.21.0-unstable-2026-09-25
Date: Mon, 28 Sep 2026 10:14:47 +0000
Message-ID: <538170.c5867928226@nixpkgs.nixlore.dev>
In-Reply-To: <538170@nixpkgs.nixlore.dev>
References: <538170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538170#issuecomment-5867928226
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 538170`
Commit: [`8a766bf2a94020654f956c2bc7b2fa18084d603e`](https://github.com/NixOS/nixpkgs/commit/8a766bf2a94020654f956c2bc7b2fa18084d603e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a766bf2a94020654f956c2bc7b2fa18084d603e..pull/538170/head))
Merge: [`1e7c1e6bcf8fa5f64452e775333217fb9fdae622`](https://github.com/NixOS/nixpkgs/commit/1e7c1e6bcf8fa5f64452e775333217fb9fdae622)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36407011372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/lsjykhwn8xr6056hsrc9kknygq178vdp-tree-sitter-pkl-0.21.0-unstable-2026-09-25 \
  /nix/store/7b8lkj3lcw1ph1dk1qglx8apk19gsm98-evil-helix-20250915 \
  /nix/store/9axxmssqqqw2gj93wx5g2nqcvzqnw7mg-helix-25.07.1 \
  /nix/store/21y2d2dlwnkgmhn01h7law1x7m44s7sz-python3.14-tree-sitter-pkl-0.21.0+unstable20260925-dist \
  /nix/store/73r30ikaqj8vc3b7g13cfhp8ccm732hv-python3.13-tree-sitter-pkl-0.21.0+unstable20260925 \
  /nix/store/1brv89kd44ji4b0ya3w0pp75aiwbvni7-python3.13-tree-sitter-pkl-0.21.0+unstable20260925-dist \
  /nix/store/irs81663d8zfilqzwrym4s513m5761v6-steelix-0-unstable-2026-05-21 \
  /nix/store/g9ibaip6v6nhdscqq7g9ymhahwhsh90a-diffsitter-0.8.4 \
  /nix/store/c3dlwkn8gamcsy3n74il28bfpsq3j8cv-python3.14-tree-sitter-pkl-0.21.0+unstable20260925
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/009jigp7ixw9zlfvlgvhy3yc0nkxx2ha-tree-sitter-pkl-0.21.0-unstable-2026-09-25 \
  /nix/store/50r789366ljmfx9wbyyvcv57617gmbyh-python3.13-tree-sitter-pkl-0.21.0+unstable20260925 \
  /nix/store/i92imsiirkvfv4z1rxg2drc6ir3x33l2-python3.14-tree-sitter-pkl-0.21.0+unstable20260925-dist \
  /nix/store/mihjh4gmpkn6msn1x679pfpvzp4qsph7-python3.13-tree-sitter-pkl-0.21.0+unstable20260925-dist \
  /nix/store/3qh9lmzqvln8nrxv87njrzbx6whc8jp5-steelix-0-unstable-2026-05-21 \
  /nix/store/8nwv67q125khk1mqvvcdyc41n0w0wici-diffsitter-0.8.4 \
  /nix/store/bgcc39hndpy3ylcmsr3wlrbbrpcvx882-evil-helix-20250915 \
  /nix/store/hzs25a2ymkwsqg18wm3k6q1538dsmvrk-helix-25.07.1 \
  /nix/store/wp70l8fcj8xjpadwikyq2895gkyxd53x-python3.14-tree-sitter-pkl-0.21.0+unstable20260925
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/1f034clzi6kw0c27mcpwn7kl3hpw0dm3-helix-25.07.1 \
  /nix/store/53xfw4vz4ism61zr6dk310y67gjzs94v-tree-sitter-pkl-0.21.0-unstable-2026-09-25 \
  /nix/store/aj8lw2v9gbb20h1kb0fj3spha7i94py0-steelix-0-unstable-2026-05-21 \
  /nix/store/zsaw9pa5l332fwn3w0cwmm1qgnz6mp4a-evil-helix-20250915 \
  /nix/store/2rcxd7mh62hj0k9i5f0bpgm2lkqy55lq-python3.13-tree-sitter-pkl-0.21.0+unstable20260925 \
  /nix/store/pjzf817b1cixm3rc765ppxnk3ky0v9za-diffsitter-0.8.4 \
  /nix/store/nyqglskd3w30vdajy7hwqcypx4ja6gbh-python3.13-tree-sitter-pkl-0.21.0+unstable20260925-dist \
  /nix/store/glghbc7fi8xpg77nkb6cdqbsfn72bk4p-python3.14-tree-sitter-pkl-0.21.0+unstable20260925 \
  /nix/store/aw1kz5lk06ak5i286kv9nq6cpkzhcryq-python3.14-tree-sitter-pkl-0.21.0+unstable20260925-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- steelix
- tree-sitter-grammars.tree-sitter-pkl
