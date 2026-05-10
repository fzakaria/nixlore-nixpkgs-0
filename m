From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godns: 3.3.6 -> 3.4.1
Date: Sun, 10 May 2026 18:12:59 +0000
Message-ID: <518713.c4415987224@nixpkgs.nixlore.dev>
In-Reply-To: <518713@nixpkgs.nixlore.dev>
References: <518713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518713#issuecomment-4415987224
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518713`
Commit: [`a761abce85346f7de12fc7f2e792e6c7230f5217`](https://github.com/NixOS/nixpkgs/commit/a761abce85346f7de12fc7f2e792e6c7230f5217) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a761abce85346f7de12fc7f2e792e6c7230f5217..pull/518713/head))
Merge: [`9670b2dde2f6fbe8d49ff3e9b6ac1abf3e10ff3f`](https://github.com/NixOS/nixpkgs/commit/9670b2dde2f6fbe8d49ff3e9b6ac1abf3e10ff3f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25635876328

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518713-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c27wjqjf5h90dxqr0nz75nhqdvk2qjh7-godns-3.4.1 \
  /nix/store/1a6w16akwxmzljjqnskl894wh9lgfgxl-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518713-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hndmg39xcbvsnfw7bvjfdir7kd2aaflz-godns-3.4.1 \
  /nix/store/b2kjsr20dlrh0fshdvlja4d75953wq68-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518713-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dadnf9hx44qzldm0i874mffbxzw05lyp-godns-3.4.1 \
  /nix/store/pi08z9wjgp6dwnhpwq9zc2krcsp09i05-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518713-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zqjrh5bxsp18z80yvp79lxj9dil46rgq-godns-3.4.1 \
  /nix/store/myab6p0v9ki2jvc0n9jb3iiddlhvbd98-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- godns
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- godns
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- godns
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- godns
- tests.config-nix-unit
