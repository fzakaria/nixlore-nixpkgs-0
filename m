From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: fix Darwin build
Date: Mon, 13 Jul 2026 02:27:16 +0000
Message-ID: <541141.c4953888253@nixpkgs.nixlore.dev>
In-Reply-To: <541141@nixpkgs.nixlore.dev>
References: <541141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541141#issuecomment-4953888253
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541141`
Commit: [`f93cef19e8c20f24cd5aff2617ac99917b489ea6`](https://github.com/NixOS/nixpkgs/commit/f93cef19e8c20f24cd5aff2617ac99917b489ea6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f93cef19e8c20f24cd5aff2617ac99917b489ea6..pull/541141/head))
Merge: [`9cc21944f1a0fdf070a6de359484b335f4f4e709`](https://github.com/NixOS/nixpkgs/commit/9cc21944f1a0fdf070a6de359484b335f4f4e709)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29219225899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/acw84ag13bkfsg0c88ap9wxhw8ppqaai-topgrade-17.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/g04yv99wiwp72r429c47nnih3812y4ml-topgrade-17.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1wci7ha2x1q2fx1jmnvigndf6di8jz6m-topgrade-17.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
