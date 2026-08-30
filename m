From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-artifact: init at 0.18.0
Date: Sun, 30 Aug 2026 20:14:42 +0000
Message-ID: <558152.c5471006850@nixpkgs.nixlore.dev>
In-Reply-To: <558152@nixpkgs.nixlore.dev>
References: <558152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558152#issuecomment-5471006850
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 558152`
Commit: [`e8e30fafe594943867941de7bab124a436078364`](https://github.com/NixOS/nixpkgs/commit/e8e30fafe594943867941de7bab124a436078364) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8e30fafe594943867941de7bab124a436078364..pull/558152/head))
Merge: [`29454a5f2051a061a1b780874d9d5b6ed92a9536`](https://github.com/NixOS/nixpkgs/commit/29454a5f2051a061a1b780874d9d5b6ed92a9536)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33332230626/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ajpkyjr50h3pqx528pipw3pma9x0cj6l-radicle-artifact-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y0b35nh9l4yxlapifda3wypng5h6hszp-radicle-artifact-0.18.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- radicle-artifact
