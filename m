From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sosreport: 4.9.1 -> 4.11.1
Date: Thu, 07 May 2026 20:19:43 +0000
Message-ID: <517798.c4400755714@nixpkgs.nixlore.dev>
In-Reply-To: <517798@nixpkgs.nixlore.dev>
References: <517798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517798#issuecomment-4400755714
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517798`
Commit: [`1033d3c9b1953ce20e96b3dd27c9b4c0cb4e8cfa`](https://github.com/NixOS/nixpkgs/commit/1033d3c9b1953ce20e96b3dd27c9b4c0cb4e8cfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1033d3c9b1953ce20e96b3dd27c9b4c0cb4e8cfa..pull/517798/head))
Merge: [`d99afe8b2d4b814caa675205c64b36a21d3b9f64`](https://github.com/NixOS/nixpkgs/commit/d99afe8b2d4b814caa675205c64b36a21d3b9f64)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25519677528

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517798-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jfnh8vgymhydbykd7ssbnjgi1jmhw5cz-python3.13-sosreport-4.11.1 \
  /nix/store/s54xmmvll84zd87nk8b36zpn2gsp6x5q-python3.13-sosreport-4.11.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517798-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k7a014jwiwcmqj8ca6nbkl619dwh7sd6-python3.13-sosreport-4.11.1 \
  /nix/store/3igl9a70bcgvpa8cxnpcavd47jxghrkn-python3.13-sosreport-4.11.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sosreport
- sosreport.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sosreport
- sosreport.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
