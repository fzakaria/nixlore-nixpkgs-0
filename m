From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-time: 2.1.0 -> 2.3.0
Date: Sat, 07 Nov 2026 06:57:20 +0000
Message-ID: <584268.c6703633215@nixpkgs.nixlore.dev>
In-Reply-To: <584268@nixpkgs.nixlore.dev>
References: <584268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584268#issuecomment-6703633215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584268`
Commit: [`b0a4307c83338d3d0c405297513cdceae92c13a1`](https://github.com/NixOS/nixpkgs/commit/b0a4307c83338d3d0c405297513cdceae92c13a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0a4307c83338d3d0c405297513cdceae92c13a1..pull/584268/head))
Merge: [`ffe634762f9b1821b7461e42dbfc01a6822e013e`](https://github.com/NixOS/nixpkgs/commit/ffe634762f9b1821b7461e42dbfc01a6822e013e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348956909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/628ysifaq49lis7z3frb46b2w4d0niz2-mcp-server-time-2.3.0 \
  /nix/store/d4zmi5i11ryj2b7fzzlal3rki6kkdfsw-mcp-server-time-2.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52pi2m0dhlvzf9wgl5l032i409cr0k48-mcp-server-time-2.3.0-dist \
  /nix/store/nl333jphi8hyfpikngsydcwq66gvlzz4-mcp-server-time-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9wfaxb2jhf2mswn8nm1lnsppfp6fm72-mcp-server-time-2.3.0 \
  /nix/store/mfdprr0q206xk5rqq3zx2yfd7w68x3zr-mcp-server-time-2.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcp-server-time

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcp-server-time

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mcp-server-time
