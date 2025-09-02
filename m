From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.11.1-etke45 -> 0.11.1-etke46
Date: Tue, 02 Sep 2025 21:31:12 +0000
Message-ID: <439720.c3246859447@nixpkgs.nixlore.dev>
In-Reply-To: <439720@nixpkgs.nixlore.dev>
References: <439720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439720#issuecomment-3246859447
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439720`
Commit: [`298b99df71b6b89bbea2cc99eb178a94b95eb70d`](https://github.com/NixOS/nixpkgs/commit/298b99df71b6b89bbea2cc99eb178a94b95eb70d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/298b99df71b6b89bbea2cc99eb178a94b95eb70d..pull/439720/head))
Merge: [`810f29386a0bd4126e8d38abf68894de2ec4fa21`](https://github.com/NixOS/nixpkgs/commit/810f29386a0bd4126e8d38abf68894de2ec4fa21)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17416220512

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439720-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zf3ikq1mzb086c6ww7nr44j8zyy8ljmd-synapse-admin-etkecc-0.11.1-etke46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439720-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8af2v9r8651823bkg96mi9p64gzl2jrw-synapse-admin-etkecc-0.11.1-etke46
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439720-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gda91rgc0cis1xl8q7nmcwap5yj2zxck-synapse-admin-etkecc-0.11.1-etke46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439720-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vxanwr2qmj2ssya18wf949whmmwq9h1s-synapse-admin-etkecc-0.11.1-etke46
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
