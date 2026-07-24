From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anubis: fix build on darwin with sandbox enabled
Date: Fri, 24 Jul 2026 20:16:42 +0000
Message-ID: <545367.c5073980621@nixpkgs.nixlore.dev>
In-Reply-To: <545367@nixpkgs.nixlore.dev>
References: <545367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545367#issuecomment-5073980621
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 545367`
Commit: [`92feb8ec80ef28e722bb56a1511a86682cc1c4f0`](https://github.com/NixOS/nixpkgs/commit/92feb8ec80ef28e722bb56a1511a86682cc1c4f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92feb8ec80ef28e722bb56a1511a86682cc1c4f0..pull/545367/head))
Merge: [`33815e24201eac7550550332c7e59c1d3f15a49f`](https://github.com/NixOS/nixpkgs/commit/33815e24201eac7550550332c7e59c1d3f15a49f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30123045374/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yhs13had1ibi4yz3nhci708i082g0165-anubis-1.26.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anubis
