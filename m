From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srgn: structuredAttrs and versionCheckHook, adda as maintainer
Date: Mon, 09 Nov 2026 07:01:25 +0000
Message-ID: <585284.c6734253590@nixpkgs.nixlore.dev>
In-Reply-To: <585284@nixpkgs.nixlore.dev>
References: <585284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585284#issuecomment-6734253590
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 585284`
Commit: [`c373413a1f2b08442b46c2ab00a4635eda2fee62`](https://github.com/NixOS/nixpkgs/commit/c373413a1f2b08442b46c2ab00a4635eda2fee62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c373413a1f2b08442b46c2ab00a4635eda2fee62..pull/585284/head))
Merge: [`432eae7f46518c442ec6e4a36505baf1f063fc7d`](https://github.com/NixOS/nixpkgs/commit/432eae7f46518c442ec6e4a36505baf1f063fc7d)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42575803102/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kfjvsb736vx6lijw3qk4zr7y03k40kpg-srgn-0.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kr3hhn9lfvx43lf61xkzb20r10zbrwid-srgn-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6pbq3z581qw4z9jmh2bkgn0wvdml7pqs-srgn-0.14.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- srgn

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- srgn

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- srgn
