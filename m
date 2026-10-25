From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql_jdbc: 13.4.0 -> 13.6.2
Date: Sun, 25 Oct 2026 05:53:25 +0000
Message-ID: <562237.c6394116514@nixpkgs.nixlore.dev>
In-Reply-To: <562237@nixpkgs.nixlore.dev>
References: <562237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562237#issuecomment-6394116514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562237`
Commit: [`2aee870b958481150bb497673959e0164bee9a2b`](https://github.com/NixOS/nixpkgs/commit/2aee870b958481150bb497673959e0164bee9a2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2aee870b958481150bb497673959e0164bee9a2b..pull/562237/head))
Merge: [`8e55eefd8ffbd7a69f1a0391c2f8d84ee8e4008d`](https://github.com/NixOS/nixpkgs/commit/8e55eefd8ffbd7a69f1a0391c2f8d84ee8e4008d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40166431349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jsyp9qydd425h67zb1y6d46y5z0xp2m-squirrel-sql-5.1.0 \
  /nix/store/m0yk1b9ldw087dzgjigy3fr1arn9i61h-mssql-jdbc-13.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykqg1x6lbfgppf8n9kdx0pb0pf2sas4q-mssql-jdbc-13.6.1 \
  /nix/store/7c157qv4qmib4n0qlbq5n45f0b31nfrr-squirrel-sql-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7c5am5ndm3vfglhasn58mwkvkfsqzpq8-mssql-jdbc-13.6.1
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
