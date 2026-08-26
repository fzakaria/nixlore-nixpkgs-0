From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.2.0 -> 2.2.1
Date: Wed, 26 Aug 2026 02:55:45 +0000
Message-ID: <556603.c5419934010@nixpkgs.nixlore.dev>
In-Reply-To: <556603@nixpkgs.nixlore.dev>
References: <556603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556603#issuecomment-5419934010
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556603`
Commit: [`743f4d1e4728aa34aa1d8d56f256773afe95ab3b`](https://github.com/NixOS/nixpkgs/commit/743f4d1e4728aa34aa1d8d56f256773afe95ab3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/743f4d1e4728aa34aa1d8d56f256773afe95ab3b..pull/556603/head))
Merge: [`01c039f40c1755cd7620aa4371a2031304d1bb17`](https://github.com/NixOS/nixpkgs/commit/01c039f40c1755cd7620aa4371a2031304d1bb17)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/32924110536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/jbnnxp34aw6m0p3zk4kpin8cav18ywdm-fscan-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/0kxv8c8wscmf7dff41f8r15c1igv567a-fscan-2.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8dv2c3k3zax469mf5f00hmg8rkzgkg6h-fscan-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fscan
