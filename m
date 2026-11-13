From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_background: 2.0.4 -> 2.0.5
Date: Fri, 13 Nov 2026 08:13:10 +0000
Message-ID: <587253.c6847703666@nixpkgs.nixlore.dev>
In-Reply-To: <587253@nixpkgs.nixlore.dev>
References: <587253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587253#issuecomment-6847703666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587253`
Commit: [`bfc6d1f588075776a6f07d9902098410c1c76a1c`](https://github.com/NixOS/nixpkgs/commit/bfc6d1f588075776a6f07d9902098410c1c76a1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfc6d1f588075776a6f07d9902098410c1c76a1c..pull/587253/head))
Merge: [`12739ba17e83eb58a2fdb4b516501c8f4d1ec56a`](https://github.com/NixOS/nixpkgs/commit/12739ba17e83eb58a2fdb4b516501c8f4d1ec56a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43390981952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hgl7ssn40adafjs3p02k6iwqqcpqj6n-pg_background-2.0.5 \
  /nix/store/792qqgxparkxxzfaqyrwpdqcwqa4abw2-pg_background-2.0.5 \
  /nix/store/q5ngq4rxslw9ijjf5v6dfmrz88lspmj6-pg_background-2.0.5 \
  /nix/store/73smzsamxgzz4ygqwrkx5r5rznjivzkp-pg_background-2.0.5 \
  /nix/store/grpphpz9ri6m0alncyw3xg3fy4gw7iqc-pg_background-2.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4qllqaqnx0q9w42yp6gzpa6kqbxys81-pg_background-2.0.5 \
  /nix/store/dbxk9r825hby2acxpmabalcjrf6w41i9-pg_background-2.0.5 \
  /nix/store/rwkl21gw88gyvvzss72bjsf79p0yx91f-pg_background-2.0.5 \
  /nix/store/53rh70jphmqc0nh0in4v0jddyggccs9f-pg_background-2.0.5 \
  /nix/store/0rx3piffj92his0ajwxmm5wqgyyx3zpn-pg_background-2.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzqd83c91616aig072vlhppdahyyy4k6-pg_background-2.0.5 \
  /nix/store/igj35fh19vfg8mpi466kqd6jgyx93f3r-pg_background-2.0.5 \
  /nix/store/cymc1c36qwpzb29j0sdnmz67b8bqd30k-pg_background-2.0.5 \
  /nix/store/3pvxvx49411qppfsjy282xzmn0w3lrqh-pg_background-2.0.5 \
  /nix/store/82rlw21idb54f24wh3garvanw5ij0fcq-pg_background-2.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- postgresql17Packages.pg_background
- postgresqlPackages.pg_background (postgresql18Packages.pg_background)
- postgresql19Packages.pg_background
- postgresql15Packages.pg_background
- postgresql16Packages.pg_background

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- postgresql16Packages.pg_background
- postgresqlPackages.pg_background (postgresql18Packages.pg_background)
- postgresql19Packages.pg_background
- postgresql15Packages.pg_background
- postgresql17Packages.pg_background

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- postgresql15Packages.pg_background
- postgresql16Packages.pg_background
- postgresql17Packages.pg_background
- postgresqlPackages.pg_background (postgresql18Packages.pg_background)
- postgresql19Packages.pg_background
