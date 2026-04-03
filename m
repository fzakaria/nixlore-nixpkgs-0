From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 9.13 -> 9.14
Date: Fri, 03 Apr 2026 15:22:43 +0000
Message-ID: <506277.c4183927340@nixpkgs.nixlore.dev>
In-Reply-To: <506277@nixpkgs.nixlore.dev>
References: <506277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506277#issuecomment-4183927340
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506277`
Commit: [`24ec699f6e7eafe4589baa35e63f06d3b51a032c`](https://github.com/NixOS/nixpkgs/commit/24ec699f6e7eafe4589baa35e63f06d3b51a032c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24ec699f6e7eafe4589baa35e63f06d3b51a032c..pull/506277/head))
Merge: [`e66e67f951caded50ddb749d123cb86f27234832`](https://github.com/NixOS/nixpkgs/commit/e66e67f951caded50ddb749d123cb86f27234832)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23949987571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506277-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/2gc4cdxssbz1vfw0k6ss80cbx8hadv0y-pgadmin-9.14 \
  /nix/store/k36wdflkgmcg5qby1hg3j9zgwn5yd8r7-pgadmin-9.14-dist \
  /nix/store/9f30qxj9fs7q8az9wlw3916njpl6z5h8-pgadmin-9.14 \
  /nix/store/gsq2w9p1q8virb9a01zqafi19852ywff-pgadmin-9.14-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506277-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wjb3v00si131db4cqarwc6fwjgkqsph4-pgadmin-9.14 \
  /nix/store/x1as17vvw1a8m5l41ph6g69g7cf5v5mv-pgadmin-9.14 \
  /nix/store/j1gwnw3r0p9kxsqw6h9kxk7q3qg10gai-pgadmin-9.14-dist \
  /nix/store/9a856ag1rghljcyf648jzgrdigvwni08-pgadmin-9.14-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506277-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1k4ask97slclz465s6d07xmmdhhb0im2-pgadmin-9.14 \
  /nix/store/vk2jgrbj6dfbpbqgwvx8agj8by0r4wna-pgadmin-9.14-dist \
  /nix/store/p8666l3nc5p0mc3s71jasrb8vqdy3dnl-pgadmin-9.14 \
  /nix/store/54lkjnqgwg9zikcwfgwfvg43sf8v9vcn-pgadmin-9.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506277-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pw6if0jinbwi74021yjmr92ym4cm5k7h-pgadmin-9.14 \
  /nix/store/ffgdva1xavx7x0hc906b1az0jhrkgza4-pgadmin-9.14 \
  /nix/store/c2vfhg4gjd509qij6k86503rxabwhgvd-pgadmin-9.14-dist \
  /nix/store/qk8c927mmj4xa1zfnzw0m1zs6m66ss4h-pgadmin-9.14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
