From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taxi 6.3.1 -> 6.3.2
Date: Sun, 30 Nov 2025 22:48:34 +0000
Message-ID: <466679.c3593726689@nixpkgs.nixlore.dev>
In-Reply-To: <466679@nixpkgs.nixlore.dev>
References: <466679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466679#issuecomment-3593726689
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466679`
Commit: [`5ad8fb2efd1fb276dda4be3b67c94de850f0e90a`](https://github.com/NixOS/nixpkgs/commit/5ad8fb2efd1fb276dda4be3b67c94de850f0e90a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad8fb2efd1fb276dda4be3b67c94de850f0e90a..pull/466679/head))
Merge: [`0eb60cac46cedc82c322779b4f088207232e0536`](https://github.com/NixOS/nixpkgs/commit/0eb60cac46cedc82c322779b4f088207232e0536)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19805956231

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466679-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kc1ll8bz9cjhavb4d92qpqkd4amwwnc2-python3.12-taxi-6.3.2 \
  /nix/store/nqp1gfwhj04lpznragwr8kbk19875f4a-python3.12-taxi-6.3.2-dist \
  /nix/store/jjcfc337g30fwif24ly8nysirq5wm7qr-python3.13-taxi-6.3.2 \
  /nix/store/v6mix0prm8dilal2sfqrcddr0mf6dim6-python3.13-taxi-6.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466679-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/363gfianh8cnazghl318kaf27r3hkm1z-python3.12-taxi-6.3.2 \
  /nix/store/amzks8sa5542majg8vy49i9pylysqp98-python3.12-taxi-6.3.2-dist \
  /nix/store/cr470rkzx37fli9xvwb3782psw0gwy9n-python3.13-taxi-6.3.2 \
  /nix/store/k1hgjdws6a723nc9y510s3hnhzrgd4x0-python3.13-taxi-6.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466679-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1l60vlm9mnyv7vz5rf3y4qb4ghikdb3f-python3.12-taxi-6.3.2 \
  /nix/store/sy89pci08a19b8wcd9kclmv46nc4w8p7-python3.12-taxi-6.3.2-dist \
  /nix/store/42a8cd5xcf9jd3nblyb5cv2q416767lp-python3.13-taxi-6.3.2 \
  /nix/store/bb0yp567g3jn672gpsf70p3r3yv7r5x4-python3.13-taxi-6.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466679-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rmbnjfypibcwgsly30slnj2sdar5pjsh-python3.12-taxi-6.3.2 \
  /nix/store/v9d6srgskysbsg5g4fmkfq4a1qj15h9r-python3.12-taxi-6.3.2-dist \
  /nix/store/qyanasrckcq623yc09fh7hnja67a8r0i-python3.13-taxi-6.3.2 \
  /nix/store/rbg0dhnq8ifhn3058g0zv0r01rw3isxv-python3.13-taxi-6.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.taxi
- python312Packages.taxi.dist
- taxi-cli (python313Packages.taxi)
- taxi-cli.dist (python313Packages.taxi.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.taxi
- python312Packages.taxi.dist
- taxi-cli (python313Packages.taxi)
- taxi-cli.dist (python313Packages.taxi.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.taxi
- python312Packages.taxi.dist
- taxi-cli (python313Packages.taxi)
- taxi-cli.dist (python313Packages.taxi.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.taxi
- python312Packages.taxi.dist
- taxi-cli (python313Packages.taxi)
- taxi-cli.dist (python313Packages.taxi.dist)
