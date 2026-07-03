From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.zoom: init at 0-unstable-2026-06-20
Date: Fri, 03 Jul 2026 02:43:52 +0000
Message-ID: <538002.c4872124496@nixpkgs.nixlore.dev>
In-Reply-To: <538002@nixpkgs.nixlore.dev>
References: <538002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538002#issuecomment-4872124496
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 538002`
Commit: [`92976f467219d225816d836a365d533c6979de3a`](https://github.com/NixOS/nixpkgs/commit/92976f467219d225816d836a365d533c6979de3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92976f467219d225816d836a365d533c6979de3a..pull/538002/head))
Merge: [`2ec56e77e50f73e9fc336f9d76a68614e3415770`](https://github.com/NixOS/nixpkgs/commit/2ec56e77e50f73e9fc336f9d76a68614e3415770)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28634812463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9np0z7h313gr6agrj59kmrvfac2i3nny-zoom.yazi-0-unstable-2026-06-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/z7cclinjvzhkx4wpmqp8ijyfhz1xhh5x-zoom.yazi-0-unstable-2026-06-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wkjz1q3wk01chyiri1i09rzaz4ddk1k8-zoom.yazi-0-unstable-2026-06-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.zoom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.zoom

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.zoom
