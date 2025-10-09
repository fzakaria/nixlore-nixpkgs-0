From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: pin textual to 5.3.0 to fix runtime
Date: Thu, 09 Oct 2025 14:05:50 +0000
Message-ID: <446069.c3386040171@nixpkgs.nixlore.dev>
In-Reply-To: <446069@nixpkgs.nixlore.dev>
References: <446069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446069#issuecomment-3386040171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446069`
Commit: [`72ddf55b43c059b997efb26e05507a343ec45106`](https://github.com/NixOS/nixpkgs/commit/72ddf55b43c059b997efb26e05507a343ec45106) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72ddf55b43c059b997efb26e05507a343ec45106..pull/446069/head))
Merge: [`7d2d720083c8440e0da8b63adf46c1faf0d0b91b`](https://github.com/NixOS/nixpkgs/commit/7d2d720083c8440e0da8b63adf46c1faf0d0b91b)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/18378095044

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446069-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/0zhrhmdhx30a9jir8q2rhhlcrg3hxnc0-harlequin-2.1.2 \
  /nix/store/8pzniw202p7y5agqflwf02klnb5b0mns-harlequin-2.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446069-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/l8sjvflskqsbyhbmpr3llb2ma6nlrwhz-harlequin-2.1.2 \
  /nix/store/53l39sdc3x2gm2l075sxxzy690vkigb6-harlequin-2.1.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446069-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/k96m2miamshibp9v9p47708nbw5j9cvs-harlequin-2.1.2 \
  /nix/store/0qjk92bpg4cglfcnzbn5yr3shn49sz4x-harlequin-2.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446069-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/lb76dr6ppcff0d140dx4ak7zk0raqh47-harlequin-2.1.2 \
  /nix/store/3pnz9hyxbfzbwv75ppyz1g5xnr8i23jp-harlequin-2.1.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- harlequin
- harlequin.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- harlequin
- harlequin.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- harlequin
- harlequin.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- harlequin
- harlequin.dist
