From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btest: 0.6.2 -> 0.6.3
Date: Tue, 19 May 2026 18:21:07 +0000
Message-ID: <522018.c4490753699@nixpkgs.nixlore.dev>
In-Reply-To: <522018@nixpkgs.nixlore.dev>
References: <522018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522018#issuecomment-4490753699
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522018`
Commit: [`a18b66a60974362512dcabca558ca57ad152dc91`](https://github.com/NixOS/nixpkgs/commit/a18b66a60974362512dcabca558ca57ad152dc91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a18b66a60974362512dcabca558ca57ad152dc91..pull/522018/head))
Merge: [`1798e8fe7f268493c3fb6f1bc54294c4cdad1daf`](https://github.com/NixOS/nixpkgs/commit/1798e8fe7f268493c3fb6f1bc54294c4cdad1daf)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26116083397

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522018-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gdvjfnvc3rszxddqg0gq3wf3b246xx1i-btest-0.6.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522018-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/srnl1zr4yzhmcr3lvb2i99nnn74jmxb5-btest-0.6.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522018-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h1d4hlak6wvpaz755f382xds7p5dd3xl-btest-0.6.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522018-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hz6kb6qn8f62l207l14v07ypqcp77cz1-btest-0.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- btest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- btest

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- btest

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- btest
