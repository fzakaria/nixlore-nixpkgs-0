From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 1.3.0 -> 1.4.0
Date: Fri, 24 Jul 2026 16:06:28 +0000
Message-ID: <545278.c5071863205@nixpkgs.nixlore.dev>
In-Reply-To: <545278@nixpkgs.nixlore.dev>
References: <545278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545278#issuecomment-5071863205
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 545278`
Commit: [`3cae914df3f5200c359c8a774eab0f19589047d8`](https://github.com/NixOS/nixpkgs/commit/3cae914df3f5200c359c8a774eab0f19589047d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cae914df3f5200c359c8a774eab0f19589047d8..pull/545278/head))
Merge: [`1070e54aa1fccf73d01b10e837dad0a381339529`](https://github.com/NixOS/nixpkgs/commit/1070e54aa1fccf73d01b10e837dad0a381339529)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30107506458/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xa57cbdcpvjdqm70amz7drmv4vihj8c6-ketesa-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/16rdniyrc6qw5g45d3z7xdix956fxmy1-ketesa-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vr1zdzjwy0vwqjd0ryz1nr7nxz685m3m-ketesa-1.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ketesa
