From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql_jdbc: 13.4.0 -> 13.6.2
Date: Fri, 06 Nov 2026 07:18:04 +0000
Message-ID: <562237.c6679480232@nixpkgs.nixlore.dev>
In-Reply-To: <562237@nixpkgs.nixlore.dev>
References: <562237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562237#issuecomment-6679480232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 562237`
Commit: [`a39ed0cfad2bae24c1424422284198a38eaab3bb`](https://github.com/NixOS/nixpkgs/commit/a39ed0cfad2bae24c1424422284198a38eaab3bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a39ed0cfad2bae24c1424422284198a38eaab3bb..pull/562237/head))
Merge: [`3e84b70ddc198f9e68a71b7dc7e2fbd024cc3af7`](https://github.com/NixOS/nixpkgs/commit/3e84b70ddc198f9e68a71b7dc7e2fbd024cc3af7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42175160018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipg2m8nkfvlcdlgza418xhnijcdkxqfm-mssql-jdbc-13.6.2 \
  /nix/store/c145kwyc3gqz636z8a2aq8lbp5c6ghn7-squirrel-sql-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnj7gknz7rk984ivl6pswnizw9hfz04f-squirrel-sql-5.1.0 \
  /nix/store/d5k2038y3cd2xx1lqljrrqkrrpgvy1cs-mssql-jdbc-13.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwyvxyr6ihjczlbx62zrhzzfvjlkyqzm-mssql-jdbc-13.6.2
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
