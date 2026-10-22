From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql_jdbc: 13.4.0 -> 13.6.2
Date: Thu, 22 Oct 2026 19:34:58 +0000
Message-ID: <562237.c6349559357@nixpkgs.nixlore.dev>
In-Reply-To: <562237@nixpkgs.nixlore.dev>
References: <562237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562237#issuecomment-6349559357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562237`
Commit: [`c2fb4fab50fac849536739bb8311ee4dbf5524ec`](https://github.com/NixOS/nixpkgs/commit/c2fb4fab50fac849536739bb8311ee4dbf5524ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2fb4fab50fac849536739bb8311ee4dbf5524ec..pull/562237/head))
Merge: [`ec6caf74ce1e71f238fa7c8cccacd8a4d9691974`](https://github.com/NixOS/nixpkgs/commit/ec6caf74ce1e71f238fa7c8cccacd8a4d9691974)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39839278775/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8c88lxznx3w44n4srhrhc1bg7wr0qha-squirrel-sql-5.1.0 \
  /nix/store/a4lv6g9ii4lyvgrx769p0fq53y07dc8c-mssql-jdbc-13.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgmwq15rsr6zaihz40y03r6k8gx8l739-mssql-jdbc-13.6.0 \
  /nix/store/d7cwzx8vvvs8mk1j56vx7v1kzsrn9dxj-squirrel-sql-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ckg86ni7h7h8bbnm07awawdpg086nbk-mssql-jdbc-13.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mssql_jdbc
- squirrel-sql

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mssql_jdbc
- squirrel-sql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mssql_jdbc
