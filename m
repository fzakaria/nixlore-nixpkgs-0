From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.12.0 -> 0.13.0
Date: Thu, 13 Aug 2026 13:59:38 +0000
Message-ID: <551759.c5281427324@nixpkgs.nixlore.dev>
In-Reply-To: <551759@nixpkgs.nixlore.dev>
References: <551759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551759#issuecomment-5281427324
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#551759](https://github.com/NixOS/nixpkgs/pull/551759)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c3b2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c3b2c34e40b9c6d98791e1667b4b7d90a63cd79))

Command: `nixpkgs-review pr 551759`
Commit: [`c4eee53a2df57b831ec0f190f9370b733a68232d`](https://github.com/NixOS/nixpkgs/commit/c4eee53a2df57b831ec0f190f9370b733a68232d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4eee53a2df57b831ec0f190f9370b733a68232d..pull/551759/head))
Merge: [`8be3871a3d140dab85f242a813ce5c105c07fd0f`](https://github.com/NixOS/nixpkgs/commit/8be3871a3d140dab85f242a813ce5c105c07fd0f)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31706574532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/5v884534g746inrjfqym09phiby8pz6s-crystfel-0.13.0 \
  /nix/store/pjr7sfsp8dxsqkcmwshwp64gzdc8wcnh-crystfel-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/rychmqd2473cp5dx7n6gzlxlgciswf0k-crystfel-0.13.0 \
  /nix/store/p3ny82kccdf1dgw76x2k2k458aral22r-crystfel-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- crystfel
- crystfel-headless

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- crystfel
- crystfel-headless

---
## CLI test
```bash
# cli commands ran with errors
/nix/store/pjr7sfsp8dxsqkcmwshwp64gzdc8wcnh-crystfel-0.13.0/bin/fg-graph
Traceback (most recent call last):
  File "/nix/store/pjr7sfsp8dxsqkcmwshwp64gzdc8wcnh-crystfel-0.13.0/bin/.fg-graph-wrapped", line 25, in <module>
    import numpy as np
ModuleNotFoundError: No module named 'numpy'

/nix/store/pjr7sfsp8dxsqkcmwshwp64gzdc8wcnh-crystfel-0.13.0/bin/peakogram-stream
Traceback (most recent call last):
  File "/nix/store/pjr7sfsp8dxsqkcmwshwp64gzdc8wcnh-crystfel-0.13.0/bin/.peakogram-stream-wrapped", line 32, in <module>
    import numpy as np
ModuleNotFoundError: No module named 'numpy'
```
