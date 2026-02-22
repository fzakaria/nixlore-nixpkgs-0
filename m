From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncer: add missing sniffio dependency
Date: Sun, 22 Feb 2026 14:51:15 +0000
Message-ID: <493003.c3941110436@nixpkgs.nixlore.dev>
In-Reply-To: <493003@nixpkgs.nixlore.dev>
References: <493003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493003#issuecomment-3941110436
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493003`
Commit: [`b58e44ea9296a4030d9269014155e524bc911091`](https://github.com/NixOS/nixpkgs/commit/b58e44ea9296a4030d9269014155e524bc911091) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b58e44ea9296a4030d9269014155e524bc911091..pull/493003/head))
Merge: [`760257e6bdd41c70bb8b43ffd1084b062a5d775d`](https://github.com/NixOS/nixpkgs/commit/760257e6bdd41c70bb8b43ffd1084b062a5d775d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22279140205

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493003-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q0gcprp82y0bla3g9cynh7y6vp331lhi-python3.13-asyncer-0.0.13 \
  /nix/store/vq8c99f12vrd4n5db5i66wda43kn1d5j-python3.13-asyncer-0.0.13-dist \
  /nix/store/0rxsrdsbj1yya67b9vi0byqfvsggh3g4-python3.14-asyncer-0.0.13 \
  /nix/store/civ4gf14wlkhmqvwscvg4zy93dw64zhr-python3.14-asyncer-0.0.13-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493003-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i9mh7kh6bllgm99apaicx84gljqwc7fy-python3.13-asyncer-0.0.13 \
  /nix/store/8rr60gqg48xkcw7r6dy6jl7lpbyv8g1q-python3.13-asyncer-0.0.13-dist \
  /nix/store/q7dviq5s59ikqcnfz3869s7fl5bacjsw-python3.14-asyncer-0.0.13 \
  /nix/store/l84jlrgg0bafmm333nji81k0afszdxs3-python3.14-asyncer-0.0.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493003-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wvp73a7ahcajc6ns3gmzrvlq54l7gm97-python3.13-asyncer-0.0.13 \
  /nix/store/z0ln77kpn4jvvjmsg1ackm7p48r3kp22-python3.13-asyncer-0.0.13-dist \
  /nix/store/kmsn996z72abapkwjnqjxkjyhlja4a71-python3.14-asyncer-0.0.13 \
  /nix/store/y6bbvdqa64mixbzhs1nmrkp7gk1kp5f1-python3.14-asyncer-0.0.13-dist
```
---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on staging-next):

- rembg
- rembg.dist

  :white_check_mark: 4 packages built:

- python313Packages.asyncer
- python313Packages.asyncer.dist
- python314Packages.asyncer
- python314Packages.asyncer.dist

---
### `aarch64-linux`

  :x: 2 packages still failing to build (also failed on staging-next):

- rembg
- rembg.dist

  :white_check_mark: 4 packages built:

- python313Packages.asyncer
- python313Packages.asyncer.dist
- python314Packages.asyncer
- python314Packages.asyncer.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages still failing to build (also failed on staging-next):

- rembg
- rembg.dist

  :white_check_mark: 4 packages built:

- python313Packages.asyncer
- python313Packages.asyncer.dist
- python314Packages.asyncer
- python314Packages.asyncer.dist
