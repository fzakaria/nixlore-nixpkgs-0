From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bendsql: init at 0.34.2
Date: Tue, 14 Jul 2026 04:05:17 +0000
Message-ID: <537762.c4965284280@nixpkgs.nixlore.dev>
In-Reply-To: <537762@nixpkgs.nixlore.dev>
References: <537762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537762#issuecomment-4965284280
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 537762`
Commit: [`67614101c0f431b60c28ce5e994e9a0eabb63483`](https://github.com/NixOS/nixpkgs/commit/67614101c0f431b60c28ce5e994e9a0eabb63483) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67614101c0f431b60c28ce5e994e9a0eabb63483..pull/537762/head))
Merge: [`6f13a365704dbc650409be7dbfcdb8e1ff680858`](https://github.com/NixOS/nixpkgs/commit/6f13a365704dbc650409be7dbfcdb8e1ff680858)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29304581898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ylysprnz4m2y0kcpcjaqnacz49njg9sa-bendsql-0.34.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/h9vv5q6jh80mmmna66cwqln779c6k5ri-bendsql-0.34.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/m6qsndfqy0vfbzhnk2kxvkv0cb9hfbxl-bendsql-0.34.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bendsql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bendsql

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bendsql
