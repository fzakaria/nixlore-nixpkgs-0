From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yaziPlugins: update on 2026-07-06
Date: Tue, 07 Jul 2026 02:51:24 +0000
Message-ID: <539004.c4899646664@nixpkgs.nixlore.dev>
In-Reply-To: <539004@nixpkgs.nixlore.dev>
References: <539004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539004#issuecomment-4899646664
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539004`
Commit: [`b0b6799f9f78511a6c67ccdf261558c091a45aa4`](https://github.com/NixOS/nixpkgs/commit/b0b6799f9f78511a6c67ccdf261558c091a45aa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0b6799f9f78511a6c67ccdf261558c091a45aa4..pull/539004/head))
Merge: [`302b6d7e8aac417331b3f81363791176a2ef01f4`](https://github.com/NixOS/nixpkgs/commit/302b6d7e8aac417331b3f81363791176a2ef01f4)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28837868242/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zvlc5wibgv1kym5cx95cgil65q3n46v7-chmod.yazi-0-unstable-2026-07-01 \
  /nix/store/g7b34v526c4xghqahls9b0mydxgxdbsw-smart-filter.yazi-0-unstable-2026-07-04 \
  /nix/store/1pv1sx4ra50g954icbvx8lrd1z4l7i4g-diff.yazi-0-unstable-2026-07-01 \
  /nix/store/0ykxnlcdbma7wdd1c2amszwc5bmp0zs2-piper.yazi-0-unstable-2026-07-05 \
  /nix/store/qhwpgf3fcqssiz220h3kx7y7dqcqi9vi-rsync.yazi-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ns9czl1vr9f5m1ghb9l45mv9vzl20csg-chmod.yazi-0-unstable-2026-07-01 \
  /nix/store/c4an0iaa3vv8fd711566ck88mfbz1m1v-piper.yazi-0-unstable-2026-07-05 \
  /nix/store/klg9dpgmr6mczrsn659d7w6jaj602xk9-rsync.yazi-1.0.1 \
  /nix/store/n5msc58z87kgwx6vgyminp9hka7q8ngn-diff.yazi-0-unstable-2026-07-01 \
  /nix/store/5yxf6mkylz25ql57kykg3f00rw1b9dfh-smart-filter.yazi-0-unstable-2026-07-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5vy3qj2qcpai30r8cxpgh0z0s8922bfr-smart-filter.yazi-0-unstable-2026-07-04 \
  /nix/store/paz0nxx33wdz89j150ys136zgiq2d55f-rsync.yazi-1.0.1 \
  /nix/store/kpz5gqd0rhzzrw3gg8p8pn82p1h6d0q4-chmod.yazi-0-unstable-2026-07-01 \
  /nix/store/61ygr1phsmy50zyqlh966a0k12nqm2l2-diff.yazi-0-unstable-2026-07-01 \
  /nix/store/4x30n3kyl52xp1aybddvygizkchf34lx-mactag.yazi-0-unstable-2026-07-01 \
  /nix/store/v7sw5pjlmfkjrjla9dvwz19frdf9g1nc-piper.yazi-0-unstable-2026-07-05
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.piper
- yaziPlugins.rsync
- yaziPlugins.smart-filter

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.piper
- yaziPlugins.rsync
- yaziPlugins.smart-filter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.mactag
- yaziPlugins.piper
- yaziPlugins.rsync
- yaziPlugins.smart-filter
