From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putzen: init at 3.3.2
Date: Fri, 10 Jul 2026 07:42:43 +0000
Message-ID: <540231.c4933128256@nixpkgs.nixlore.dev>
In-Reply-To: <540231@nixpkgs.nixlore.dev>
References: <540231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540231#issuecomment-4933128256
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540231`
Commit: [`29b42a5bc76253f054fc639c7c00d0713252041f`](https://github.com/NixOS/nixpkgs/commit/29b42a5bc76253f054fc639c7c00d0713252041f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29b42a5bc76253f054fc639c7c00d0713252041f..pull/540231/head))
Merge: [`20d6aadf1476028e3a303f81292d2e5df6a0d670`](https://github.com/NixOS/nixpkgs/commit/20d6aadf1476028e3a303f81292d2e5df6a0d670)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/29077189265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6yf62frpb6b2fmvngscbm5xk4k3ij50y-putzen-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6xj25w509k6aj9mz5rl7ifb1sgmqz83j-putzen-3.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/z95fjc6pfs9gvki5sf4qa44wfz0fn5im-putzen-3.3.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- putzen
