From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: 2026-1.2 -> 2026-1.3
Date: Sun, 31 May 2026 19:51:04 +0000
Message-ID: <523745.c4587893336@nixpkgs.nixlore.dev>
In-Reply-To: <523745@nixpkgs.nixlore.dev>
References: <523745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523745#issuecomment-4587893336
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523745`
Commit: [`fa9569b67f46d9e8eec53bedc64b55718b228526`](https://github.com/NixOS/nixpkgs/commit/fa9569b67f46d9e8eec53bedc64b55718b228526) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa9569b67f46d9e8eec53bedc64b55718b228526..pull/523745/head))
Merge: [`b71ca63c70ad4660c7907e4775df036f0f93a9b7`](https://github.com/NixOS/nixpkgs/commit/b71ca63c70ad4660c7907e4775df036f0f93a9b7)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/26722641936

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/f21drjn5b75i2f2nwpryrx2bvk05655q-irpf-2026-1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/vz8c7w5vhy3z10sc8fsk7ziyli4hc8sv-irpf-2026-1.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/5wjzw79072arpygk00h9ahd36w57xvvj-irpf-2026-1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/sxm3frq18sbmgk2ja9hskasqhjkpsxc7-irpf-2026-1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- irpf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- irpf

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- irpf

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- irpf
