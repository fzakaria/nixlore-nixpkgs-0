From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] taplo: modernize, adopt
Date: Tue, 04 Nov 2025 14:56:14 +0000
Message-ID: <458478.c3486401853@nixpkgs.nixlore.dev>
In-Reply-To: <458478@nixpkgs.nixlore.dev>
References: <458478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458478#issuecomment-3486401853
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458478 --skip-package servo`
Commit: [`c8b6a04378e7634daa2307f93daf246697cda870`](https://github.com/NixOS/nixpkgs/commit/c8b6a04378e7634daa2307f93daf246697cda870) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8b6a04378e7634daa2307f93daf246697cda870..pull/458478/head))
Merge: [`eb6f0772ef62d70d8bc5806479cc0f2190ed4c04`](https://github.com/NixOS/nixpkgs/commit/eb6f0772ef62d70d8bc5806479cc0f2190ed4c04)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19072276958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0a5w1yzjmjxkxz78wkrlmra0m00kla95-taplo-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458478-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dg30442h8zqfnss4rm1k4104v3spnq2i-taplo-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458478-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q02vvwaaah7agpls4yiildv277dffcv1-taplo-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/447fswbmxirh0awks46bpa6vqpr0vldb-taplo-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- taplo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- taplo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- taplo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- taplo
