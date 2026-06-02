From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: add patch for correct grammar extensions on darwin
Date: Tue, 02 Jun 2026 14:07:07 +0000
Message-ID: <527139.c4603211207@nixpkgs.nixlore.dev>
In-Reply-To: <527139@nixpkgs.nixlore.dev>
References: <527139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527139#issuecomment-4603211207
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527139`
Commit: [`8d06e58e43f3dd4f76202c61716255d10b9303a0`](https://github.com/NixOS/nixpkgs/commit/8d06e58e43f3dd4f76202c61716255d10b9303a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d06e58e43f3dd4f76202c61716255d10b9303a0..pull/527139/head))
Merge: [`098072dde8e3aae43b6c1d3b0bad6fe68660be90`](https://github.com/NixOS/nixpkgs/commit/098072dde8e3aae43b6c1d3b0bad6fe68660be90)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/26823913696

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527139-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hm3g1i1pjk7w6qv42zbbbvrcy7677zyj-steelix-0-unstable-2026-05-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527139-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/16pwxiirq87ws516aml0vr3kbr9w1d5c-steelix-0-unstable-2026-05-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527139-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5lbg57pgxp4ymdki6id9m2qp9sv9apyg-steelix-0-unstable-2026-05-21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527139-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/q8g1hdwgq1ishvjgwqw73v9fbwm3yv4w-steelix-0-unstable-2026-05-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
