From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Thu, 27 Nov 2025 14:47:56 +0000
Message-ID: <465626.c3586268740@nixpkgs.nixlore.dev>
In-Reply-To: <465626@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#issuecomment-3586268740
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465626`
Commit: [`e9b3e606fc5ae7cba2ecb825f886c3e87dd14012`](https://github.com/NixOS/nixpkgs/commit/e9b3e606fc5ae7cba2ecb825f886c3e87dd14012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9b3e606fc5ae7cba2ecb825f886c3e87dd14012..pull/465626/head))
Merge: [`930a0fc3794717350cfea4e94cfc724e9a6ea2df`](https://github.com/NixOS/nixpkgs/commit/930a0fc3794717350cfea4e94cfc724e9a6ea2df)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/19739820392

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/3cbr7jj9wqnyqqjy12dwi5qnhdrhpxhj-python3.12-colcon-cmake-0.2.29 \
  /nix/store/c5iqg5xk3qiigqsf17bb6h24vznw1ma8-python3.12-colcon-cmake-0.2.29-dist \
  /nix/store/fwrjnhmdzdyvbz0c12wqwcl3xrfrrlwr-python3.13-colcon-cmake-0.2.29 \
  /nix/store/8c88pwih270pz331c2dyr74myvj9wi79-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/0r54sgzbnkj9cbzz2l44vp6bvzw00k9w-python3.12-colcon-cmake-0.2.29 \
  /nix/store/kmqm385y4m3hs77l4wb4ahz67mxarih4-python3.12-colcon-cmake-0.2.29-dist \
  /nix/store/y83cjqnnrfrq3r7n70xs6fnlmnnhzg6a-python3.13-colcon-cmake-0.2.29 \
  /nix/store/idawq6bh7af7a6abxafzhlpv8n3kfadd-python3.13-colcon-cmake-0.2.29-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/z4qidv5jgsyx5rl8qn5wq5c5a8c1521r-python3.12-colcon-cmake-0.2.29 \
  /nix/store/78gqjl9rw11lchs1rsdjkj9b6xdp3ai7-python3.12-colcon-cmake-0.2.29-dist \
  /nix/store/kimymxr5mvqzzcav3r7b4v3cpmv66lvr-python3.13-colcon-cmake-0.2.29 \
  /nix/store/sskbp5bk52d01z4q3xys95pk8mzrmgcp-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/rdqhqq5m81qa8b6m69v2m55dm2zhwr37-python3.12-colcon-cmake-0.2.29 \
  /nix/store/bn1h8jqsqpy96ajdd768mlvpg4wh9h62-python3.12-colcon-cmake-0.2.29-dist \
  /nix/store/nngcl57a4zj62nhq9k9yf2i710ni74lj-python3.13-colcon-cmake-0.2.29 \
  /nix/store/9bvxlgrwi1fh0fx63pk4g9i367xsbr3l-python3.13-colcon-cmake-0.2.29-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-cmake
- python312Packages.colcon-cmake.dist
- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-cmake
- python312Packages.colcon-cmake.dist
- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-cmake
- python312Packages.colcon-cmake.dist
- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-cmake
- python312Packages.colcon-cmake.dist
- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist
