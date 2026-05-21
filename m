From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-lang: init at 0.3.1
Date: Thu, 21 May 2026 13:24:00 +0000
Message-ID: <522457.c4508690753@nixpkgs.nixlore.dev>
In-Reply-To: <522457@nixpkgs.nixlore.dev>
References: <522457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522457#issuecomment-4508690753
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522457`
Commit: [`981c063cd8426f38ba79f2fabf84872515db110c`](https://github.com/NixOS/nixpkgs/commit/981c063cd8426f38ba79f2fabf84872515db110c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/981c063cd8426f38ba79f2fabf84872515db110c..pull/522457/head))
Merge: [`4baaa39d55dd58c6857f64c8e3e4bafd7f1ba73f`](https://github.com/NixOS/nixpkgs/commit/4baaa39d55dd58c6857f64c8e3e4bafd7f1ba73f)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/26228337339

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522457-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8kkk4qszm1bnv73w6m24pispbb9ljm33-t-lang-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522457-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kjra8kzxpdqh1y49w4srwh16dj84cyzi-t-lang-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522457-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/j5cg2z0vjbz3xw52c0qidaz2byy654v9-t-lang-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522457-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/a1sj4svpi1khc5zq95lvcq6fgjbgdws2-t-lang-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- t-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- t-lang
