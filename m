From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcld: 0.41.0 -> 0.55.0
Date: Tue, 28 Apr 2026 06:00:34 +0000
Message-ID: <514318.c4332723011@nixpkgs.nixlore.dev>
In-Reply-To: <514318@nixpkgs.nixlore.dev>
References: <514318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514318#issuecomment-4332723011
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514318`
Commit: [`edadd815ab0f79cbc96d78b90dd7131690c5c7a6`](https://github.com/NixOS/nixpkgs/commit/edadd815ab0f79cbc96d78b90dd7131690c5c7a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edadd815ab0f79cbc96d78b90dd7131690c5c7a6..pull/514318/head))
Merge: [`9ee6501a7c1576480c6361a05fcc7a3a4dffa7e0`](https://github.com/NixOS/nixpkgs/commit/9ee6501a7c1576480c6361a05fcc7a3a4dffa7e0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25036383781

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514318-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b6vvwlqgff9knpd2ki2kn58103n8jg0l-tcld-0.55.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514318-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sv2881a76l2zmcg935glbhl0yy2adzh6-tcld-0.55.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514318-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4zn3fyimmc86ykdw5knbfpzgy3bq6l1n-tcld-0.55.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514318-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g6gv67rqvrp5q73fml7pwlna79q8g3gr-tcld-0.55.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tcld

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tcld

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tcld

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tcld
