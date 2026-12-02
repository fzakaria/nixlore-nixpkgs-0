From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.30.2 -> 1.31.0
Date: Wed, 02 Dec 2026 21:31:51 +0000
Message-ID: <596697.c7359410055@nixpkgs.nixlore.dev>
In-Reply-To: <596697@nixpkgs.nixlore.dev>
References: <596697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596697#issuecomment-7359410055
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596697`
Commit: [`715bdbc4516bc929b41369609a623495609b5a78`](https://github.com/NixOS/nixpkgs/commit/715bdbc4516bc929b41369609a623495609b5a78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/715bdbc4516bc929b41369609a623495609b5a78..pull/596697/head))
Merge: [`4a167a51b940fac997e47382f6dcd9750f317f75`](https://github.com/NixOS/nixpkgs/commit/4a167a51b940fac997e47382f6dcd9750f317f75)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/46946219933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/3yl6d8am8bsz5fhf4acik836bj82y92c-zeditor \
  /nix/store/i8ns72y305im7iibhqafrl13cbcx4fcf-zed-editor-1.31.0 \
  /nix/store/5clfxrm4pc5chzkybwz0nzx8bf4ml7j4-zed-editor-1.31.0-remote_server
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/0avmv38n2ww330fgp5wxdp9bv01vbspk-zed-editor-1.31.0-remote_server \
  /nix/store/jr7g2vckiqsxf67i2vxag0smcfv8wb3q-zeditor \
  /nix/store/6370v8afb525yj2sl8w5zdg0lwslz1hw-zed-editor-1.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/5ap6livwg20vks1llzacy4bc1zpaklj6-zed-editor-1.31.0 \
  /nix/store/10f93vz27l7jwaga46dxr0i7i3x0qnd3-zed-editor-1.31.0-remote_server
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
