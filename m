From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: fix build with proxyVendor
Date: Mon, 13 Jul 2026 22:33:44 +0000
Message-ID: <541418.c4963429169@nixpkgs.nixlore.dev>
In-Reply-To: <541418@nixpkgs.nixlore.dev>
References: <541418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541418#issuecomment-4963429169
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541418`
Commit: [`8814f3ae1a8e7071e690ac7c68e13b65880b9443`](https://github.com/NixOS/nixpkgs/commit/8814f3ae1a8e7071e690ac7c68e13b65880b9443) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8814f3ae1a8e7071e690ac7c68e13b65880b9443..pull/541418/head))
Merge: [`60fc7f9621f2be03ef4985725ce0293328ae8734`](https://github.com/NixOS/nixpkgs/commit/60fc7f9621f2be03ef4985725ce0293328ae8734)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29289975134/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/pcabwzf3xnihqm8f3dg5sc7h5zc8yk40-ipatool-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ynkl0y3jk8wsznkdp6pcpmj6ah51w13a-ipatool-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/dki4g7d5bid3089chn4fbdlxj9b3gs6f-ipatool-2.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ipatool
