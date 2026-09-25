From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.156.1 -> 0.157.0
Date: Fri, 25 Sep 2026 13:16:17 +0000
Message-ID: <566823.c5833024192@nixpkgs.nixlore.dev>
In-Reply-To: <566823@nixpkgs.nixlore.dev>
References: <566823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566823#issuecomment-5833024192
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566823`
Commit: [`55c8d9546d28bef8b5a6a9c784783535e56d5022`](https://github.com/NixOS/nixpkgs/commit/55c8d9546d28bef8b5a6a9c784783535e56d5022) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55c8d9546d28bef8b5a6a9c784783535e56d5022..pull/566823/head))
Merge: [`d3d2b2003e18bb28ff912373849fcd976497d472`](https://github.com/NixOS/nixpkgs/commit/d3d2b2003e18bb28ff912373849fcd976497d472)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/36131575828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/ffjvf10g8vk5v03k7fv1xw855grq272g-codex-acp-1.12.0 \
  /nix/store/pzvkmmr1nrkxmx59ki3xn1n4fma3v4mn-codex-0.157.0 \
  /nix/store/xvh15y1sr5nwxzcdfsba5cipsq7fmhn5-t3code-0.0.40
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/0810d37whi8km8swh9aamxw0abmzfahv-codex-0.157.0 \
  /nix/store/dwp3fi4wwifp6vnws46y62z7397m19w9-t3code-0.0.40 \
  /nix/store/29wp8b7k4rafvmy4lwsj3j5cgpr31krz-codex-acp-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/4hlf6hwm2z8g90hgix7y7hfz824wk0bj-codex-0.157.0 \
  /nix/store/wnq2qlk635gfqrmc0lpx30y34rqklhv5-codex-acp-1.12.0 \
  /nix/store/3w5v1c05mawz2r01zjj0p9pjjb46hq12-t3code-0.0.40
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code
