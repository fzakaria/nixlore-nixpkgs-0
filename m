From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 20:19:40 +0000
Message-ID: <513745.c4347238417@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4347238417
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p element-call -p grafana -p hedgedoc -p joplin-cli -p synapse-admin`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126299136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/2dikfp6zl3acnlza8ygdszcm7kwn3iw2-element-call-0.18.0 \
  /nix/store/xg6fg189bgza0pldsb8r6k79vcs170kn-grafana-13.0.1 \
  /nix/store/fdls0qq0cr45jxzbn6yqh4a4x53drhsw-hedgedoc-1.10.8 \
  /nix/store/p790cgz58drk7fpzvngacjpfvaxkib28-joplin-cli-3.5.1 \
  /nix/store/mavdd9x6vcks4rq0amc1f1gi3f158y6k-synapse-admin-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/rjmm0hv1k5wfqm50bsqrf62c7l9hi4qz-element-call-0.18.0 \
  /nix/store/7v1mrm8mfs55j8d964vsvxrwms2mxn3p-grafana-13.0.1 \
  /nix/store/zyiq0jkrjh2rszc8lawb8q2xykqs8pvp-hedgedoc-1.10.8 \
  /nix/store/aclqsfq2hqnnfr0rpczd4mc7grzcc2a6-joplin-cli-3.5.1 \
  /nix/store/w006g55r6calvfrkqmh8vmzw6zjxpp2p-synapse-admin-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/3m2nrz194kpf2zdm3gy0530pyp5lmm0g-element-call-0.18.0 \
  /nix/store/a1v9imja2q84n5wgk4a64sjqhmq0my40-grafana-13.0.1 \
  /nix/store/cmwpqs83rdrckyd2r91yr4ja9l448lca-joplin-cli-3.5.1 \
  /nix/store/sgb8vm99p3v2kv7iaqz9pq072zh2m1rg-synapse-admin-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hc5av4njbwfjaak2s3gp55r3653rap42-element-call-0.18.0 \
  /nix/store/kdidwgw7aw4ahxj0z0qwklaalw7fai87-grafana-13.0.1 \
  /nix/store/rp8ax94wvg1m8yvfg7pn3ssx5gz0mmpg-joplin-cli-3.5.1 \
  /nix/store/sc94cj7pi8cfac9zj2f8kphln6mp0p0m-synapse-admin-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- element-call
- grafana
- hedgedoc
- joplin-cli
- synapse-admin

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- element-call
- grafana
- hedgedoc
- joplin-cli
- synapse-admin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- element-call
- grafana
- joplin-cli
- synapse-admin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- element-call
- grafana
- joplin-cli
- synapse-admin
