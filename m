From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distgen: 2.2 -> 2.3
Date: Sun, 19 Apr 2026 20:19:22 +0000
Message-ID: <511379.c4276736802@nixpkgs.nixlore.dev>
In-Reply-To: <511379@nixpkgs.nixlore.dev>
References: <511379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511379#issuecomment-4276736802
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511379`
Commit: [`063cd2c310560289a068f07df532d92e807c3472`](https://github.com/NixOS/nixpkgs/commit/063cd2c310560289a068f07df532d92e807c3472) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/063cd2c310560289a068f07df532d92e807c3472..pull/511379/head))
Merge: [`dd18623621f2ff3610d1e879143f35ff8306b88c`](https://github.com/NixOS/nixpkgs/commit/dd18623621f2ff3610d1e879143f35ff8306b88c)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/24638124125

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511379-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/92vq8zfjgk5ahxnvby178kzbqsa7hcw6-distgen-2.3 \
  /nix/store/vij146516zvw10y531ar83i5v7d8256l-distgen-2.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511379-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/q8ywawbifii5np9p7zz8zhmm5k1grwvl-distgen-2.3 \
  /nix/store/8in9d874xcxa1r8zyk030n53dfg1yggq-distgen-2.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511379-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/pjzckhy7llk7qr8f7qwwllm8n3wiw1nw-distgen-2.3 \
  /nix/store/9fl04glzx1imqg8rzmk4b0f1mhjsj3mq-distgen-2.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511379-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/lwyvr2yxqi23m1nxkq67367lh6rmjb7g-distgen-2.3 \
  /nix/store/8zrgjwhlya1fxnji8rzqnp3q5czxca7a-distgen-2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- distgen
- distgen.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- distgen
- distgen.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- distgen
- distgen.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- distgen
- distgen.dist
