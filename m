From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rosdistro: init at 1.0.1
Date: Tue, 17 Feb 2026 11:17:45 +0000
Message-ID: <465878.c3914098895@nixpkgs.nixlore.dev>
In-Reply-To: <465878@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878#issuecomment-3914098895
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465878`
Commit: [`480c5010dc70b7a6f4560c8695cbd01794086f20`](https://github.com/NixOS/nixpkgs/commit/480c5010dc70b7a6f4560c8695cbd01794086f20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/480c5010dc70b7a6f4560c8695cbd01794086f20..pull/465878/head))
Merge: [`34a9856eae2424ba2be8d9cc31a5c25c121c38f1`](https://github.com/NixOS/nixpkgs/commit/34a9856eae2424ba2be8d9cc31a5c25c121c38f1)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/22096197866

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/xk7faxq4y895v49rb2d3kvgiilvv9bb7-python3.13-rosdistro-1.0.1 \
  /nix/store/rdn2kkraf2p3r1x8swx1797g26vxgjvp-python3.13-rosdistro-1.0.1-dist \
  /nix/store/afpcrg9xj63az5byhrh47npq0r7rnrj6-python3.14-rosdistro-1.0.1 \
  /nix/store/v7ahgfn29ymigwsaxayy1mmn4cz0k0f9-python3.14-rosdistro-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/dqhibnnjp9la9d02ym4cj065fin69mji-python3.13-rosdistro-1.0.1 \
  /nix/store/gj0rbm399lqrbgv4h4xc2b3rr79vqhm2-python3.13-rosdistro-1.0.1-dist \
  /nix/store/130diw1sg98yvpqr62phm6rx07bwqid7-python3.14-rosdistro-1.0.1 \
  /nix/store/wxskpf3i77481bzc78qgzzsx1va20hkw-python3.14-rosdistro-1.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/xhkgbgz1qia0b7g6m3hir81lqqh44pz3-python3.13-rosdistro-1.0.1 \
  /nix/store/3qnyizfbqaih57byi5bk5q46lmwic1mr-python3.13-rosdistro-1.0.1-dist \
  /nix/store/m3caj7zq7z5w11g5b1c8ap4dacvr8gra-python3.14-rosdistro-1.0.1 \
  /nix/store/33chsdczqhzlkg0j34amvis8yg9yc617-python3.14-rosdistro-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465878-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/q84bh6gz4m91i6fy7c2jfbk75jqvpbbd-python3.13-rosdistro-1.0.1 \
  /nix/store/fyhc49awn8br9lxnrvq4nvamhar7ndwb-python3.13-rosdistro-1.0.1-dist \
  /nix/store/yzq0qqmpn42vynwwlmg1aqmx5142z28h-python3.14-rosdistro-1.0.1 \
  /nix/store/w60yh7lf4vcxwjdx2yvzk94lh114q901-python3.14-rosdistro-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.rosdistro
- python313Packages.rosdistro.dist
- python314Packages.rosdistro
- python314Packages.rosdistro.dist
