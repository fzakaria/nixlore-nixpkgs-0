From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockfile-progs: 0.1.19 -> 0.2.0
Date: Wed, 13 May 2026 18:23:20 +0000
Message-ID: <519858.c4444060151@nixpkgs.nixlore.dev>
In-Reply-To: <519858@nixpkgs.nixlore.dev>
References: <519858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519858#issuecomment-4444060151
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519858`
Commit: [`e1e079ad0bfbf2dcf8759d04eab37e4c3d4ae72e`](https://github.com/NixOS/nixpkgs/commit/e1e079ad0bfbf2dcf8759d04eab37e4c3d4ae72e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1e079ad0bfbf2dcf8759d04eab37e4c3d4ae72e..pull/519858/head))
Merge: [`54b60526e7d2a2493e3f6ba654e69b75a2f22db9`](https://github.com/NixOS/nixpkgs/commit/54b60526e7d2a2493e3f6ba654e69b75a2f22db9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25817738619

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519858-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4w7kpsy2hjqial32bll8y4l3lbs9vg5m-lockfile-progs-0.2.0 \
  /nix/store/a24zdk4rvxyjndl2m9qb3mq1zxpy0bfq-logcheck-1.4.7 \
  /nix/store/wqmx5l6v17yfpimwlw49am040r2qibcb-monkeysphere-0.44
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519858-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3z0c2f50ggvdkfd1v2d4w9z0kax7kg10-lockfile-progs-0.2.0 \
  /nix/store/6mk729j0cacykvlyq5fw9kqpbjk0gg25-logcheck-1.4.7 \
  /nix/store/45ba4lbyw3wx8r516sxc8156vj4cp5ix-monkeysphere-0.44
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519858-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gradwfi4m4c7sk649mhkln6kkdwlpp3g-lockfile-progs-0.2.0 \
  /nix/store/7rxsh9ayfs169d4npzv7ijmrabgqbwx3-logcheck-1.4.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519858-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y97lxzr8qg93c0cf7gyjsd6cr5mgg1ck-lockfile-progs-0.2.0 \
  /nix/store/5jgv7dzkdxmsmxqlbzfghgpzy5lycwla-logcheck-1.4.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lockfile-progs
- logcheck
- monkeysphere

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lockfile-progs
- logcheck
- monkeysphere

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- lockfile-progs
- logcheck

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- lockfile-progs
- logcheck
