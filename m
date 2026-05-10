From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwt-hack: 2.0.0 -> 2.5.0
Date: Sun, 10 May 2026 08:15:25 +0000
Message-ID: <518614.c4414814229@nixpkgs.nixlore.dev>
In-Reply-To: <518614@nixpkgs.nixlore.dev>
References: <518614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518614#issuecomment-4414814229
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518614`
Commit: [`a3cf24f8e62cc22c933bf01da107a336b15cd25d`](https://github.com/NixOS/nixpkgs/commit/a3cf24f8e62cc22c933bf01da107a336b15cd25d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3cf24f8e62cc22c933bf01da107a336b15cd25d..pull/518614/head))
Merge: [`b4abe2a864253ffca7b5b60e0a52530dc0964381`](https://github.com/NixOS/nixpkgs/commit/b4abe2a864253ffca7b5b60e0a52530dc0964381)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25623441718

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518614-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/86axc95xf5hsprmpvqh69pafg12wsrfw-jwt-hack-2.5.0 \
  /nix/store/nlm79qsvbfxgjj7aza1gb3p9fzb956z1-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518614-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y52js4p44wci02pl2dhzx07ahaah73ls-jwt-hack-2.5.0 \
  /nix/store/jdx4inf6yz39azmmmc7660ig3zsbmfmq-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518614-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jb51cp3kc4yx6lbgfzizsaj8dlq8kcbr-jwt-hack-2.5.0 \
  /nix/store/4d2h4k2kdq1xb40k7rc6i7hlbfh5dq9i-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518614-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9ckiyx454asy8541l4rlvgczwracwywj-jwt-hack-2.5.0 \
  /nix/store/2dr0nlg46vl4cm243x28cfhcbhzhdryr-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jwt-hack
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jwt-hack
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jwt-hack
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jwt-hack
- tests.config-nix-unit
