From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.30.4 -> 0.31.0
Date: Fri, 15 May 2026 19:49:45 +0000
Message-ID: <520609.c4462939277@nixpkgs.nixlore.dev>
In-Reply-To: <520609@nixpkgs.nixlore.dev>
References: <520609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520609#issuecomment-4462939277
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520609`
Commit: [`e6c071e402fda537f7d1bbd55c3365e0f124880e`](https://github.com/NixOS/nixpkgs/commit/e6c071e402fda537f7d1bbd55c3365e0f124880e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6c071e402fda537f7d1bbd55c3365e0f124880e..pull/520609/head))
Merge: [`299650de60572584ea2217bc43c879919637b9c6`](https://github.com/NixOS/nixpkgs/commit/299650de60572584ea2217bc43c879919637b9c6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25937408763

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520609-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/937wd65l5hkv3vy22kj3n1ahd63k47v7-cargo-dist-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520609-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sxmy23pkzf9hc3pp03vh5a67wnm7bk9x-cargo-dist-0.31.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520609-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/szqw2nvn97pc5yijrk4qh4zmzg2b32rv-cargo-dist-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520609-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hwsfkisbyr8shd7dd47gg6paxaxr3c2q-cargo-dist-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-dist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-dist
