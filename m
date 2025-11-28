From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rosdistro: init at 1.0.1
Date: Fri, 28 Nov 2025 09:03:09 +0000
Message-ID: <465878.c3588453217@nixpkgs.nixlore.dev>
In-Reply-To: <465878@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878#issuecomment-3588453217
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465878`
Commit: [`c9ebc44aed263730dcbb65f26ace39af9d2837d9`](https://github.com/NixOS/nixpkgs/commit/c9ebc44aed263730dcbb65f26ace39af9d2837d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9ebc44aed263730dcbb65f26ace39af9d2837d9..pull/465878/head))
Merge: [`cba5c0863efe9d2aa21862a797a4fe7fff91ad00`](https://github.com/NixOS/nixpkgs/commit/cba5c0863efe9d2aa21862a797a4fe7fff91ad00)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/19758811187

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/6dpxsa28892anim88hv5djfq2aqvwfyf-python3.12-rosdistro-1.0.1 \
  /nix/store/d1mxi2jhr9p52iwf0h6y8ypwbc3n4gi4-python3.12-rosdistro-1.0.1-dist \
  /nix/store/9bbkqpdmsgf9brj1gs74z2c3fssj7n9r-python3.13-rosdistro-1.0.1 \
  /nix/store/5ww945xsxj2bi4qbqqh80l1r88g05yhw-python3.13-rosdistro-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/g9y8q7l2nz9bbbc736wgx3910g12r8i8-python3.12-rosdistro-1.0.1 \
  /nix/store/s7nj1c6ds8civhb4s7p34cs4li547vgp-python3.12-rosdistro-1.0.1-dist \
  /nix/store/k9gqlinv83ifglvh1wyhrnhw9lqi5sca-python3.13-rosdistro-1.0.1 \
  /nix/store/16n0a2hk78inhxf1l82xxmhk001x411c-python3.13-rosdistro-1.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/dwsmqqizhls03s46vjwz24a58axk1sbq-python3.12-rosdistro-1.0.1 \
  /nix/store/9vx3kdk7bpyg9shmm38sg6533fsysrqn-python3.12-rosdistro-1.0.1-dist \
  /nix/store/kdw9lzyhf3jgfnva6md8svxwwfcr2yq2-python3.13-rosdistro-1.0.1 \
  /nix/store/pbj2spjkvn1r9c4jm84ckpzcj1s0xi4w-python3.13-rosdistro-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/gyb6azzf6m466jd7d85qy1yvklmnrkgl-python3.12-rosdistro-1.0.1 \
  /nix/store/k4kx7qwjfaxilwj4x87vka6b7vih614a-python3.12-rosdistro-1.0.1-dist \
  /nix/store/3hpdcza3fmjrhf5yqbvpwkamvhy0v86w-python3.13-rosdistro-1.0.1 \
  /nix/store/xb095iwk40cx4nqqypvmb6v3s0flgx8i-python3.13-rosdistro-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.rosdistro
- python312Packages.rosdistro.dist
- python313Packages.rosdistro
- python313Packages.rosdistro.dist
