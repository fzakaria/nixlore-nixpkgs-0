From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.omni-trash: init at 0-unstable-2026-06-10
Date: Sun, 14 Jun 2026 05:55:40 +0000
Message-ID: <531380.c4700857097@nixpkgs.nixlore.dev>
In-Reply-To: <531380@nixpkgs.nixlore.dev>
References: <531380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531380#issuecomment-4700857097
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531380`
Commit: [`14e5d9588e575f3e0d90742d44073876afdcf34f`](https://github.com/NixOS/nixpkgs/commit/14e5d9588e575f3e0d90742d44073876afdcf34f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14e5d9588e575f3e0d90742d44073876afdcf34f..pull/531380/head))
Merge: [`711e37b335d136312be66f7903c78519aa8585c7`](https://github.com/NixOS/nixpkgs/commit/711e37b335d136312be66f7903c78519aa8585c7)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27489932711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3iddcis1g2jbfsn37b4zqa7mbp1rmpj7-omni-trash.yazi-0-unstable-2026-06-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9l0kkfaprh9ss6xp0355b50clk4g0g2k-omni-trash.yazi-0-unstable-2026-06-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dx4x6vfnq93r5l54afpp6h352n6xanla-omni-trash.yazi-0-unstable-2026-06-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.omni-trash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.omni-trash

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.omni-trash
