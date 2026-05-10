From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpd8editor: 0.0.16 -> 0.0.18
Date: Sun, 10 May 2026 13:07:03 +0000
Message-ID: <518695.c4415360378@nixpkgs.nixlore.dev>
In-Reply-To: <518695@nixpkgs.nixlore.dev>
References: <518695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518695#issuecomment-4415360378
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518695`
Commit: [`a0c70f7db3ef4cf3e91a0ead6a840266abd06cb0`](https://github.com/NixOS/nixpkgs/commit/a0c70f7db3ef4cf3e91a0ead6a840266abd06cb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0c70f7db3ef4cf3e91a0ead6a840266abd06cb0..pull/518695/head))
Merge: [`ea949c2883e62a6a3d380b1344524440e463231a`](https://github.com/NixOS/nixpkgs/commit/ea949c2883e62a6a3d380b1344524440e463231a)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25629378488

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s4d8bxl6632ircpnpwlfirqkdkkbxr9x-lpd8editor-0.0.18 \
  /nix/store/bziirga08v5lzlsry39l0jsbcfd7n3sw-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518695-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/97vz8dhwr9i85s4gcvv5cw922d1x2xqv-lpd8editor-0.0.18 \
  /nix/store/k3z36ih9jjqfgrcm8gh8dc7z9hh1k2z5-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518695-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b2swmmcra9ck8d544hr98ldbnyvpjq9b-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518695-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7n2mnmvyp2prv3qlr8wjrq20wx59afb2-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lpd8editor
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lpd8editor
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
