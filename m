From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kvrocks: 2.15.0 -> 2.16.0
Date: Mon, 22 Jun 2026 06:27:10 +0000
Message-ID: <534139.c4765510014@nixpkgs.nixlore.dev>
In-Reply-To: <534139@nixpkgs.nixlore.dev>
References: <534139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534139#issuecomment-4765510014
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534139 -p kvrocks.tests`
Commit: [`f6526ce18135eb0afa2e84d60bd2ccc908d77949`](https://github.com/NixOS/nixpkgs/commit/f6526ce18135eb0afa2e84d60bd2ccc908d77949) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6526ce18135eb0afa2e84d60bd2ccc908d77949..pull/534139/head))
Merge: [`3b0a3cab21fbf0fa9ad0177ff36095ff7d1ac3d3`](https://github.com/NixOS/nixpkgs/commit/3b0a3cab21fbf0fa9ad0177ff36095ff7d1ac3d3)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27933773522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vb046rmcsbpy6xxpd83d5h3k3ffbgjm4-kvrocks-test-hook-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yy6c2xywad3h71wyn528v1x6h0jdmvji-kvrocks-test-hook-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/barndklxydrfbsrrg8bmhhrdahifrb8i-kvrocks-test-hook-test
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kvrocks.tests.hook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kvrocks.tests.hook

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kvrocks.tests.hook
