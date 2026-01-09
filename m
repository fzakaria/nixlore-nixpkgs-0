From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke51 -> 0.11.1-etke52
Date: Fri, 09 Jan 2026 22:31:48 +0000
Message-ID: <478547.c3730799816@nixpkgs.nixlore.dev>
In-Reply-To: <478547@nixpkgs.nixlore.dev>
References: <478547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478547#issuecomment-3730799816
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478547`
Commit: [`0c13ba6b7227e87e4b340f2a08011af4d1157597`](https://github.com/NixOS/nixpkgs/commit/0c13ba6b7227e87e4b340f2a08011af4d1157597) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c13ba6b7227e87e4b340f2a08011af4d1157597..pull/478547/head))
Merge: [`c860cdb0bd30692b2b9a273799a4bb289c1df5d3`](https://github.com/NixOS/nixpkgs/commit/c860cdb0bd30692b2b9a273799a4bb289c1df5d3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20867068859

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478547-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x6f608np2yqid5wjd7sbc7wvvfqd9wbi-synapse-admin-etkecc-0.11.1-etke52
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478547-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wgv6slabx40mbynfd60hh98aqs9kkc89-synapse-admin-etkecc-0.11.1-etke52
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478547-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dbyz8dff5l6rnvw98xsxagziscvsf75q-synapse-admin-etkecc-0.11.1-etke52
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478547-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lwhprjbhcwxjpc7h4dsp9d9cqa3r4ca1-synapse-admin-etkecc-0.11.1-etke52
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
