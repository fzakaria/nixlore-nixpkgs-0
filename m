From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-hijack: 3.7.9 -> 3.8.1
Date: Tue, 20 Oct 2026 04:46:01 +0000
Message-ID: <574885.c6283595338@nixpkgs.nixlore.dev>
In-Reply-To: <574885@nixpkgs.nixlore.dev>
References: <574885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574885#issuecomment-6283595338
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574885`
Commit: [`344eb601b118e26b7e8d95751ef8ad544e5ffe5d`](https://github.com/NixOS/nixpkgs/commit/344eb601b118e26b7e8d95751ef8ad544e5ffe5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/344eb601b118e26b7e8d95751ef8ad544e5ffe5d..pull/574885/head))
Merge: [`bbdd5eeb16c8c89e841a00b93abe0b5df9b7c260`](https://github.com/NixOS/nixpkgs/commit/bbdd5eeb16c8c89e841a00b93abe0b5df9b7c260)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39369225609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9h3qigalim2a35rdmxnzd3whflinvyf-python3.13-django-hijack-3.8.0 \
  /nix/store/5cqxkhhy6c5q73lh1qn99s083h4nwqpf-python3.14-django-hijack-3.8.0 \
  /nix/store/i1z44ih37a179737dplyylvizlxcgdl1-python3.14-django-hijack-3.8.0-dist \
  /nix/store/jkfn3061f4fb7agp0cwwniaxwmmp4bfk-python3.13-django-hijack-3.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vwk1342vgggnr2xb7ny1amz24jh3hy4-python3.14-django-hijack-3.8.0 \
  /nix/store/nvz0mpi2vvc2715m8d1yb304idp8d92c-python3.13-django-hijack-3.8.0 \
  /nix/store/zdky2dir8wp9ry1by0a5rnc0fkh3g47m-python3.13-django-hijack-3.8.0-dist \
  /nix/store/lyf8rhsrzgb3qdzyy68dk20zysxajdsf-python3.14-django-hijack-3.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjjjxwlwd8y3q5d6261fq0brks83ln9a-python3.14-django-hijack-3.8.0-dist \
  /nix/store/wa9s3f44wp1xnqgnx4jshjb1hpc4mc29-python3.13-django-hijack-3.8.0-dist \
  /nix/store/ssibvsd3ghsn8yprv3vjykmmhpgcyh5v-python3.14-django-hijack-3.8.0 \
  /nix/store/qy050nq0nlfkr5c5ahk4ifil3hnfvkjz-python3.13-django-hijack-3.8.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- pretix

  :white_check_mark: 2 packages built:

- python314Packages.django-hijack
- python313Packages.django-hijack

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pretix

  :white_check_mark: 2 packages built:

- python313Packages.django-hijack
- python314Packages.django-hijack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-hijack
- python314Packages.django-hijack
