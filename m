From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-git: 2.1.0 -> 2.3.0
Date: Sat, 07 Nov 2026 07:01:20 +0000
Message-ID: <584267.c6703671179@nixpkgs.nixlore.dev>
In-Reply-To: <584267@nixpkgs.nixlore.dev>
References: <584267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584267#issuecomment-6703671179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584267`
Commit: [`9a07de07ece841c29fe967601361c7ba9a686128`](https://github.com/NixOS/nixpkgs/commit/9a07de07ece841c29fe967601361c7ba9a686128) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a07de07ece841c29fe967601361c7ba9a686128..pull/584267/head))
Merge: [`1f4d3c092c81684cb45688c6c4a9be5920f7020a`](https://github.com/NixOS/nixpkgs/commit/1f4d3c092c81684cb45688c6c4a9be5920f7020a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348995759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7znsgvfymi6i239m12rlaf95q9li4vc2-mcp-server-git-2.3.0-dist \
  /nix/store/0j66g9xcc8wiw1hi0g6kz9v5xcja7sli-mcp-server-git-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qhpv9imj0x0886rwc1l639k776zjjmr-mcp-server-git-2.3.0-dist \
  /nix/store/kf669ipb607497djaanpqrjsp8m189n4-mcp-server-git-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d12r4pnnhm4jqgf5gcwrc1p0yr9ky6r2-mcp-server-git-2.3.0 \
  /nix/store/qjn17i9wgr75ikd194l6z2bx5b6y9cnw-mcp-server-git-2.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcp-server-git

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcp-server-git

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mcp-server-git
