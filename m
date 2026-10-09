From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.13.7 -> 1.14.4
Date: Fri, 09 Oct 2026 05:20:46 +0000
Message-ID: <570572.c6074830840@nixpkgs.nixlore.dev>
In-Reply-To: <570572@nixpkgs.nixlore.dev>
References: <570572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570572#issuecomment-6074830840
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 570572`
Commit: [`76ff714fa1b71bacbf2d3f01e31ca5617d679b0e`](https://github.com/NixOS/nixpkgs/commit/76ff714fa1b71bacbf2d3f01e31ca5617d679b0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76ff714fa1b71bacbf2d3f01e31ca5617d679b0e..pull/570572/head))
Merge: [`4c81ff1b0ce06042f06bf2ad4266a0c9f2b6aa69`](https://github.com/NixOS/nixpkgs/commit/4c81ff1b0ce06042f06bf2ad4266a0c9f2b6aa69)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/37887718568/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/ziln8h14w360iwy4619iz5ynfbff6mw5-obsidian-1.14.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/ab0m8dlbcw2g5chr6g7ab63hz4y7bsg5-obsidian-1.14.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/4qbnsz20qf56bmmimfqjvz6frbkm7brz-obsidian-1.14.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- obsidian

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- obsidian

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- obsidian
