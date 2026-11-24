From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: update kitty-bin in updateScript
Date: Tue, 24 Nov 2026 07:50:27 +0000
Message-ID: <592460.c7125429861@nixpkgs.nixlore.dev>
In-Reply-To: <592460@nixpkgs.nixlore.dev>
References: <592460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592460#issuecomment-7125429861
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592460 --tests`
Commit: [`d8ce1ddffa016111cb9a9ee37b9f083cd552fd96`](https://github.com/NixOS/nixpkgs/commit/d8ce1ddffa016111cb9a9ee37b9f083cd552fd96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8ce1ddffa016111cb9a9ee37b9f083cd552fd96..pull/592460/head))
Merge: [`55daf7cf728885b90ccb6b82616b4f8344945ddd`](https://github.com/NixOS/nixpkgs/commit/55daf7cf728885b90ccb6b82616b4f8344945ddd)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/45350244260/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6f6pwgdbn35y0gr30c62jmy91b17fmkm-kitty-bin-0.51.1
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kitty-bin
