From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: fix build on darwin
Date: Sun, 28 Jun 2026 08:53:26 +0000
Message-ID: <535882.c4825439558@nixpkgs.nixlore.dev>
In-Reply-To: <535882@nixpkgs.nixlore.dev>
References: <535882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535882#issuecomment-4825439558
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 535882 -p python3Packages.afdko`
Commit: [`bf959d33312809ad956ff73309dc78d82fcfc160`](https://github.com/NixOS/nixpkgs/commit/bf959d33312809ad956ff73309dc78d82fcfc160) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf959d33312809ad956ff73309dc78d82fcfc160..pull/535882/head))
Merge: [`bc4d1bd4f61faa6e7e4ad40083e24ffa522b9f3f`](https://github.com/NixOS/nixpkgs/commit/bc4d1bd4f61faa6e7e4ad40083e24ffa522b9f3f)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28316815079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a5a48c6r1262kyx186bg0wa6q00my9cx-python3.13-afdko-5.0.1 \
  /nix/store/4mzbak7vi9qx13vdc6nn755m0c1z6ygl-python3.13-afdko-5.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/4djzs465a7fa9s6wi1zgan2k0r8hvdg5-python3.13-afdko-5.0.1-dist \
  /nix/store/w5hvnfczcyz30x52rj0vbqp0pnxaivpn-python3.13-afdko-5.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/25c2gq6rkrxqnxfwkxdwvcn0rg8pzz9j-python3.13-afdko-5.0.1-dist \
  /nix/store/mbn75k35nsw2ra1qqszmmfamlpxcic8g-python3.13-afdko-5.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python3Packages.afdko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- python3Packages.afdko

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- python3Packages.afdko
