From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Tue, 05 May 2026 19:00:42 +0000
Message-ID: <454832.c4382160351@nixpkgs.nixlore.dev>
In-Reply-To: <454832@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832#issuecomment-4382160351
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454832`
Commit: [`4631291664bfbb21bfac718a610c2889ab4ae6b6`](https://github.com/NixOS/nixpkgs/commit/4631291664bfbb21bfac718a610c2889ab4ae6b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4631291664bfbb21bfac718a610c2889ab4ae6b6..pull/454832/head))
Merge: [`a714499e6a0c8116e53caa8e4baa8d59524bd5e9`](https://github.com/NixOS/nixpkgs/commit/a714499e6a0c8116e53caa8e4baa8d59524bd5e9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25393947991

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454832-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/irn2m0hk95aw9av6bi99z9f693156cky-tsduck-3.43-4549
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454832-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xd4g1277lvyfm4g0siyfavq861w6bffy-tsduck-3.43-4549
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454832-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k6kk02lmscrb8pflfki2rfp54cwq3cq3-tsduck-3.43-4549
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454832-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mmrlqqppyc0xy5a70np3j0xlgshm8d5b-tsduck-3.43-4549
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tsduck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tsduck

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tsduck

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tsduck
