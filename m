From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyphone: 2.4.1 -> 2.5.1
Date: Sun, 10 May 2026 15:00:03 +0000
Message-ID: <518715.c4415590921@nixpkgs.nixlore.dev>
In-Reply-To: <518715@nixpkgs.nixlore.dev>
References: <518715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518715#issuecomment-4415590921
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518715`
Commit: [`7f678e17331886c8887b9705184882a2e608634a`](https://github.com/NixOS/nixpkgs/commit/7f678e17331886c8887b9705184882a2e608634a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f678e17331886c8887b9705184882a2e608634a..pull/518715/head))
Merge: [`aa553b87853a851b67321727f3b1cd42271859f2`](https://github.com/NixOS/nixpkgs/commit/aa553b87853a851b67321727f3b1cd42271859f2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25631447309

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518715-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7nfy273v57l8ngqbgg3mmsvwxijsxvww-polyphone-2.5.1 \
  /nix/store/f7515nrksrv0xixqqlxc9vnnvj0wqz4m-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518715-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0f9z2ny27j9ys4p1p0nvnql9ibv33fkv-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518715-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gw9rwfhvnyiknimgddcg9kcwqv1pvbx4-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518715-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/inwa2k0sn4zfib3qkjal7wb4wglxgq8c-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- polyphone
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
