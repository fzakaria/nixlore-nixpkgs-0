From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-vhdl: 2.0.3-unstable-2026-09-14 -> 2.0.3-unstable-2026-10-24
Date: Sun, 01 Nov 2026 14:10:11 +0000
Message-ID: <581192.c6559071983@nixpkgs.nixlore.dev>
In-Reply-To: <581192@nixpkgs.nixlore.dev>
References: <581192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581192#issuecomment-6559071983
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581192`
Commit: [`f1d61e41350272f8a9ade38058e6bf448f0f5fd8`](https://github.com/NixOS/nixpkgs/commit/f1d61e41350272f8a9ade38058e6bf448f0f5fd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1d61e41350272f8a9ade38058e6bf448f0f5fd8..pull/581192/head))
Merge: [`5dab7d57f9604f6b08ee669607fd923e36f6e8b4`](https://github.com/NixOS/nixpkgs/commit/5dab7d57f9604f6b08ee669607fd923e36f6e8b4)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/41312732832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/v076plf2f0sy3k3q9m59mzqr0j4475n9-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/j6lm5iiwdhg4pvndk1m4wdqyz5fkbhzx-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/0rq9sgiss8x9rl87n3wm51ii5q8136ki-helix-25.07.1 \
  /nix/store/ck9dqpd0zd9dswapmmp44v6whfp4k97x-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/6i8cb32b0yvgd46pg959jip03jck2fpg-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/3ix9liqnabmf4yw7wp0gl5m2y77rryyy-steelix-0-unstable-2026-10-18 \
  /nix/store/g551rg075ms2knggvakhab839j627dhp-evil-helix-20250915 \
  /nix/store/2y282zgakf2am3qmawap70hz5k0bbh38-diffsitter-0.8.4 \
  /nix/store/hk0b7cp32p12qrcvgk1alrmv2afi00vh-tree-sitter-vhdl-2.0.3-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/nica31qqhw887j6dldqy4n67a65yc0r8-steelix-0-unstable-2026-10-18 \
  /nix/store/csavkl9knsb6aw35bicy38czav14bmi5-evil-helix-20250915 \
  /nix/store/5hyyp1c7pb5dgvlg6x9n48qvnmkqsbr6-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/q3ka7f36y7zdrh2jzmyw5ljria1n6jkk-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/3aijdysn5hv096idsnws96qjhq8d97hi-helix-25.07.1 \
  /nix/store/dhhjz7vqa36i0qj6q93q1rxg9dgxb9r7-tree-sitter-vhdl-2.0.3-unstable-2026-10-24 \
  /nix/store/lk2hcbwnrx89598laxkci7wrk6c6ljv0-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/k4zzc3asb84p82y3x0sc1wg4bqyv2rdw-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/a5x5ws50la8icsb3ynmdsckilmjbklwp-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/0mdqd7b53bihp4lvz0cpwh4i9byc09km-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/f4ibiyqyv0nn3llvdsim5wqk51c4lqka-helix-25.07.1 \
  /nix/store/k43cg5nyr0pi3ciacbplkavwsgakxvyl-steelix-0-unstable-2026-10-18 \
  /nix/store/74c2r64vwj5d4kx5r1s4l9gibjfxf104-evil-helix-20250915 \
  /nix/store/agphy66hd8l59lavfdzq0dljx26a19db-diffsitter-0.8.4 \
  /nix/store/756nfafzkwpmkqxn8ks4nm4zzkcizp0p-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024-dist \
  /nix/store/0kals18mspq8caa3hjs3i9c3964234rk-python3.14-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/ijfi1d6z70dzwvvwivnrscrvs1w5qapl-python3.13-tree-sitter-vhdl-2.0.3+unstable20261024 \
  /nix/store/q65yfglhvn0ycmlhhswicswqgwvx24kh-tree-sitter-vhdl-2.0.3-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
