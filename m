From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikmod: 3.2.9 -> 3.2.10
Date: Thu, 22 Oct 2026 19:20:33 +0000
Message-ID: <562279.c6349274743@nixpkgs.nixlore.dev>
In-Reply-To: <562279@nixpkgs.nixlore.dev>
References: <562279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562279#issuecomment-6349274743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562279`
Commit: [`616aeb2f1b7e81ba1d1c97ea7fbcc6b9bae20572`](https://github.com/NixOS/nixpkgs/commit/616aeb2f1b7e81ba1d1c97ea7fbcc6b9bae20572) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/616aeb2f1b7e81ba1d1c97ea7fbcc6b9bae20572..pull/562279/head))
Merge: [`c1386fa55b1e3c5bc4f1c2e4f09458e7b7a7af74`](https://github.com/NixOS/nixpkgs/commit/c1386fa55b1e3c5bc4f1c2e4f09458e7b7a7af74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39837957108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfar33cp9grsrnwvgv5j2chfc1frzh1v-mikmod-3.2.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yaq0lbgda2nym9a7yljpy996qn05nw6d-mikmod-3.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mikmod

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mikmod

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
