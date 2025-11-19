From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobox: ensure grep is in the PATH
Date: Wed, 19 Nov 2025 07:37:07 +0000
Message-ID: <463010.c3551231148@nixpkgs.nixlore.dev>
In-Reply-To: <463010@nixpkgs.nixlore.dev>
References: <463010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463010#issuecomment-3551231148
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463010`
Commit: [`7db9bcded434b40fcec59e034a821fd25385eba1`](https://github.com/NixOS/nixpkgs/commit/7db9bcded434b40fcec59e034a821fd25385eba1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7db9bcded434b40fcec59e034a821fd25385eba1..pull/463010/head))
Merge: [`5d3730abc380afb4fd82eff106649513eddd9df4`](https://github.com/NixOS/nixpkgs/commit/5d3730abc380afb4fd82eff106649513eddd9df4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19493353538

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463010-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vvcmgpzvalg47srni3kdi1zl8hqpyv0-apx-gui-1.0.4 \
  /nix/store/bwyf5x7b1y0x270vlpb73pclfixh69vq-apx-2.4.5 \
  /nix/store/jb62k6qgdmnih591dxj6v12n8a9x5yzz-boxbuddy-2.5.3 \
  /nix/store/691smhgw7crgv604sf8qffk3j37q4pxr-distrobox-1.8.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463010-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x19653h17ll520vz9mahsqnpl6hy29wg-apx-2.4.5 \
  /nix/store/rb1wvvsbyybxvqvyi8h3bavmk0s997f3-apx-gui-1.0.4 \
  /nix/store/bg3ddkyhqmggv5cbbf3bv69as75njayl-boxbuddy-2.5.3 \
  /nix/store/30g4g44gkl9y1hipj777z7r6qzh4xvjr-distrobox-1.8.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- apx
- apx-gui
- boxbuddy
- distrobox

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- apx
- apx-gui
- boxbuddy
- distrobox

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
