From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: unbreak
Date: Fri, 29 May 2026 19:15:09 +0000
Message-ID: <525681.c4578983535@nixpkgs.nixlore.dev>
In-Reply-To: <525681@nixpkgs.nixlore.dev>
References: <525681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525681#issuecomment-4578983535
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525681`
Commit: [`26d180eac2014aa909faf0168eda40e25d5bf860`](https://github.com/NixOS/nixpkgs/commit/26d180eac2014aa909faf0168eda40e25d5bf860) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d180eac2014aa909faf0168eda40e25d5bf860..pull/525681/head))
Merge: [`4b6d3f8497deccf13a83a2b8d38b5ef3652f1860`](https://github.com/NixOS/nixpkgs/commit/4b6d3f8497deccf13a83a2b8d38b5ef3652f1860)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26656790111

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525681-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y20vap6z9hj84ly5q0s07p5b9cg543qq-perl5.42.0-cope-0-unstable-2025-06-20 \
  /nix/store/r6422dynf7519xfmpsbrzsfqi2df0was-perl5.42.0-cope-0-unstable-2025-06-20-devdoc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525681-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9lmj46c1krfaqfgpnjw3awri6b2a9y0n-perl5.42.0-cope-0-unstable-2025-06-20 \
  /nix/store/mxa44x4cx7s7llndynklw41ml47d3gad-perl5.42.0-cope-0-unstable-2025-06-20-devdoc
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525681-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ar3b3xbjckfhxq65bdnf6cy8p3xw0qws-perl5.42.0-cope-0-unstable-2025-06-20 \
  /nix/store/inal0dc52r72llklwqy65fnm6airciqa-perl5.42.0-cope-0-unstable-2025-06-20-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525681-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9bmjkpv1hkn9gdsln1jbrrs2v16r1wf0-perl5.42.0-cope-0-unstable-2025-06-20 \
  /nix/store/6s6hp1ya4hg3vys236gwamyps1qrk5n2-perl5.42.0-cope-0-unstable-2025-06-20-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cope

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cope

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cope
