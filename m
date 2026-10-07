From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayugram-desktop: 7.0.9 -> 7.2.9
Date: Wed, 07 Oct 2026 17:17:30 +0000
Message-ID: <571310.c6043015112@nixpkgs.nixlore.dev>
In-Reply-To: <571310@nixpkgs.nixlore.dev>
References: <571310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571310#issuecomment-6043015112
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 571310`
Commit: [`644ea847dd29b2747a2810bc5fe619c9de121e44`](https://github.com/NixOS/nixpkgs/commit/644ea847dd29b2747a2810bc5fe619c9de121e44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/644ea847dd29b2747a2810bc5fe619c9de121e44..pull/571310/head))
Merge: [`40f7e6405508fe76403f6d84c48d013f33eae913`](https://github.com/NixOS/nixpkgs/commit/40f7e6405508fe76403f6d84c48d013f33eae913)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/37626589876/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/29j3i9h838yk7g0p595dcglkkc0w9saq-ayugram-desktop-7.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/p9yiv86a560avihp6s62q68hvaj97rjr-ayugram-desktop-7.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/k1bqimiq1ilfm7v1w8kj8bwy9s33h81y-ayugram-desktop-7.2.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ayugram-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ayugram-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ayugram-desktop
