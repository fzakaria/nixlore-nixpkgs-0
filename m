From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-metadata: init at 0.2.5
Date: Tue, 28 Oct 2025 23:36:06 +0000
Message-ID: <440675.c3458985509@nixpkgs.nixlore.dev>
In-Reply-To: <440675@nixpkgs.nixlore.dev>
References: <440675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440675#issuecomment-3458985509
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440675`
Commit: [`16f76d30132c3b8bbea911798c7408093ba7fbb1`](https://github.com/NixOS/nixpkgs/commit/16f76d30132c3b8bbea911798c7408093ba7fbb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16f76d30132c3b8bbea911798c7408093ba7fbb1..pull/440675/head))
Merge: [`8cc60ebce48f51107094e6dcd244f688de6c44c0`](https://github.com/NixOS/nixpkgs/commit/8cc60ebce48f51107094e6dcd244f688de6c44c0)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/18892160648

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440675-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/cyxcf4hpcm4dazjxrlacv2mv9bdlbmn7-python3.12-colcon-metadata-0.2.5 \
  /nix/store/h2mxbc825wv0fh5l7kv509q543jmwc1p-python3.12-colcon-metadata-0.2.5-dist \
  /nix/store/4i3qx60brazfk0fzb4vi41f9b3calpc6-python3.13-colcon-metadata-0.2.5 \
  /nix/store/fcscd1j28f636qm33il7jrvmma8bk158-python3.13-colcon-metadata-0.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440675-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/mkkx0rdidx9j7i8sacxa6acinc2djgx8-python3.12-colcon-metadata-0.2.5 \
  /nix/store/39crxrm7xbl8rs4h5ddic8xhwx6f86b8-python3.12-colcon-metadata-0.2.5-dist \
  /nix/store/ha9l0grxi1sa8f42am78p2l3jkb97ahf-python3.13-colcon-metadata-0.2.5 \
  /nix/store/s9hnig7iv9lmg9j4n7p0alrg6iv78ydw-python3.13-colcon-metadata-0.2.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440675-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/bsvlm1sm2g72cw5wnq5bjbxn74bmfscn-python3.12-colcon-metadata-0.2.5 \
  /nix/store/8az404x0xwd7wwbjpla2c1l3gxzbd5aq-python3.12-colcon-metadata-0.2.5-dist \
  /nix/store/xzr8hzxgbnb8b282h4kaw3vr4knjf8r0-python3.13-colcon-metadata-0.2.5 \
  /nix/store/92kf8cnlgrxgxrzdcs58ci4a175niwrb-python3.13-colcon-metadata-0.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440675-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/slnp5x9j51y528fczqyl6d2g2x6n3ij5-python3.12-colcon-metadata-0.2.5 \
  /nix/store/6bzfh5zbhskrg6pziibslp2wqgzqkx5p-python3.12-colcon-metadata-0.2.5-dist \
  /nix/store/kp6yj8prwli7fpba4hca8ibi51cf8rff-python3.13-colcon-metadata-0.2.5 \
  /nix/store/bnjd71cgrhb3m53zwmn9ny3ik855yghj-python3.13-colcon-metadata-0.2.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-metadata
- python312Packages.colcon-metadata.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-metadata
- python312Packages.colcon-metadata.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-metadata
- python312Packages.colcon-metadata.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-metadata
- python312Packages.colcon-metadata.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
