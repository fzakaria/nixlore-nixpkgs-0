From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 22.1 -> 22.3
Date: Sun, 03 May 2026 05:03:46 +0000
Message-ID: <516033.c4365435857@nixpkgs.nixlore.dev>
In-Reply-To: <516033@nixpkgs.nixlore.dev>
References: <516033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516033#issuecomment-4365435857
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516033`
Commit: [`67bf3bcc1ad15029ebedf0988461b6a162da0b0e`](https://github.com/NixOS/nixpkgs/commit/67bf3bcc1ad15029ebedf0988461b6a162da0b0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67bf3bcc1ad15029ebedf0988461b6a162da0b0e..pull/516033/head))
Merge: [`0ccfb2939831332ef50fc102dae43fd132d0091d`](https://github.com/NixOS/nixpkgs/commit/0ccfb2939831332ef50fc102dae43fd132d0091d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25270248934

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hg2qmzmaph346sfcbalvihlxqvhsfgz4-cjdns-tools-22.3 \
  /nix/store/jj5sv7dn069giwby5ammz0sak9vfs1cs-cjdns-22.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i8as4wk7yb0xm9w023qxl7in561v3qbm-cjdns-22.3 \
  /nix/store/npwynxd750yycsqwsdpz0gr46hbzp2ds-cjdns-tools-22.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516033-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p8ap9vw6b5k6kcxjkqqkq5i3w21z4b48-cjdns-tools-22.3 \
  /nix/store/p6ysqcrng1wk2yy2cjgjysji6p63j9ax-cjdns-22.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516033-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pq5b6v09y7r2aji16bc63ihcd4mk70ww-cjdns-22.3 \
  /nix/store/vl1dx7pf4kydnl8df0cvsa58kbyf5k0q-cjdns-tools-22.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cjdns
- cjdns-tools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cjdns
- cjdns-tools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- cjdns
- cjdns-tools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- cjdns
- cjdns-tools
