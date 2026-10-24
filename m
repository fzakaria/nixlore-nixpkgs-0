From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins: update on 2026-10-24
Date: Sat, 24 Oct 2026 05:13:38 +0000
Message-ID: <578169.c6380251606@nixpkgs.nixlore.dev>
In-Reply-To: <578169@nixpkgs.nixlore.dev>
References: <578169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578169#issuecomment-6380251606
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578169`
Commit: [`394c80ffb9d0130d7f1961baf550da828a9af6e4`](https://github.com/NixOS/nixpkgs/commit/394c80ffb9d0130d7f1961baf550da828a9af6e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/394c80ffb9d0130d7f1961baf550da828a9af6e4..pull/578169/head))
Merge: [`c98035d8685eae83b8e167f8efb19e49f53563fa`](https://github.com/NixOS/nixpkgs/commit/c98035d8685eae83b8e167f8efb19e49f53563fa)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/40065213903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3v2n5pjvnpwa4y4x6bkg1yggybw5b9zf-full-border.yazi-0-unstable-2026-10-23 \
  /nix/store/d1lvbvkwxwx1ymkr015l8h3n151xjcra-nord.yazi-0-unstable-2026-10-23 \
  /nix/store/ip790xz6r33rskv5dihhdcyzpqgypp8f-mount.yazi-0-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8ycm3a61c5sm6iybmlrv5slsdx03ffqm-nord.yazi-0-unstable-2026-10-23 \
  /nix/store/vjlis49xgagkcmd6pv3010ll9nrwinjc-mount.yazi-0-unstable-2026-10-23 \
  /nix/store/9630r2gd5m7xyv1q1wh0rfa7jvzaqvnh-full-border.yazi-0-unstable-2026-10-23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1frs0scsa048vyj7if5qz8f039g3d6sy-full-border.yazi-0-unstable-2026-10-23 \
  /nix/store/kpyvhaxbc5z98cz2akvpmvd590bbscpp-nord.yazi-0-unstable-2026-10-23 \
  /nix/store/vyfkmc8z8bnw722llh2ik89fi94d6vkz-mount.yazi-0-unstable-2026-10-23
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.full-border
- yaziPlugins.nord
- yaziPlugins.mount

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.full-border
- yaziPlugins.mount
- yaziPlugins.nord

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.full-border
- yaziPlugins.mount
- yaziPlugins.nord
