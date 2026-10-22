From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: 1.44.1 -> 1.45.2
Date: Thu, 22 Oct 2026 16:00:33 +0000
Message-ID: <563930.c6345243123@nixpkgs.nixlore.dev>
In-Reply-To: <563930@nixpkgs.nixlore.dev>
References: <563930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563930#issuecomment-6345243123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563930`
Commit: [`ea77c781d0c19c462f62f0d3d568347f0b066c1b`](https://github.com/NixOS/nixpkgs/commit/ea77c781d0c19c462f62f0d3d568347f0b066c1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea77c781d0c19c462f62f0d3d568347f0b066c1b..pull/563930/head))
Merge: [`8bde401a2dc12df0e83d8d38a6762e7cc0f1ffae`](https://github.com/NixOS/nixpkgs/commit/8bde401a2dc12df0e83d8d38a6762e7cc0f1ffae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39809238304/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0izcncnl4z2q42cspalcnzfbcxx3lhrm-gammu-1.45.0 \
  /nix/store/8bmia2ismcwx74aj5wygd484zr1wvmn0-python3.13-python-gammu-3.5.0-dist \
  /nix/store/346i98akls2p1rqwqh0qdbiqhy0945sk-python3.14-python-gammu-3.5.0 \
  /nix/store/5lh6xik2q0cgydbiy3lr8kll3dyy66lf-python3.14-python-gammu-3.5.0-dist \
  /nix/store/yy8ldxf9fgvw31sbs2v798balr473mr0-python3.13-python-gammu-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xal6a0qqdxbr4z8r692j59cbmxrrpvm2-python3.13-python-gammu-3.5.0-dist \
  /nix/store/5kxp46cdb10iha11c555ab5qnc51w73d-python3.13-python-gammu-3.5.0 \
  /nix/store/lr96hbpw5cf9qbhzy03d25m8mll602sb-gammu-1.45.0 \
  /nix/store/qcd24zsxa9qp9r8ij3yn1mb3lj8kfs4m-python3.14-python-gammu-3.5.0 \
  /nix/store/3fp3zgb0r89sh1wwj0w5y8gxgy96277m-python3.14-python-gammu-3.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gammu
- python314Packages.python-gammu
- python313Packages.python-gammu

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gammu
- python314Packages.python-gammu
- python313Packages.python-gammu

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
