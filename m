From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.31.0 -> 1.32.0
Date: Wed, 09 Dec 2026 21:53:52 +0000
Message-ID: <599994.c7567044736@nixpkgs.nixlore.dev>
In-Reply-To: <599994@nixpkgs.nixlore.dev>
References: <599994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599994#issuecomment-7567044736
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 599994`
Commit: [`8f66865c9b64e530dbe54858c80612440d0aa29f`](https://github.com/NixOS/nixpkgs/commit/8f66865c9b64e530dbe54858c80612440d0aa29f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f66865c9b64e530dbe54858c80612440d0aa29f..pull/599994/head))
Merge: [`fa2b093a258804f786ca3d788ae960da7dfa183f`](https://github.com/NixOS/nixpkgs/commit/fa2b093a258804f786ca3d788ae960da7dfa183f)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48387876939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/bn15q4lks0p67xi08ymyssxbnxnh89g9-zed-editor-1.32.0-remote_server \
  /nix/store/2hbi4sn46y0nmq028p5aq5y8jd8gbxyg-zed-editor-1.32.0 \
  /nix/store/i1gzzn66g7a2grxhf7zr818fcrsqxhd2-zeditor
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/2v9nk6260r2qs9qfgb8w9yjmpjzdj5c7-zeditor \
  /nix/store/x91x9644242vv3yl9sc8sh16d10ng1ij-zed-editor-1.32.0 \
  /nix/store/cgy3lg1qc86gjyfymr5qcj6g0fs7i7hn-zed-editor-1.32.0-remote_server
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/m1jmdvpgl3y7qhr68l0cn106fd6fkrp1-zed-editor-1.32.0 \
  /nix/store/n6q05dcbs7yi207ia6dgcd6w5xczrlkw-zed-editor-1.32.0-remote_server
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zed-editor
