From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Sat, 23 May 2026 13:34:16 +0000
Message-ID: <519749.c4525510406@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4525510406
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519749`
Commit: [`662e6a6392481a3c08fe1b3b35aee37b7f7a23e5`](https://github.com/NixOS/nixpkgs/commit/662e6a6392481a3c08fe1b3b35aee37b7f7a23e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/662e6a6392481a3c08fe1b3b35aee37b7f7a23e5..pull/519749/head))
Merge: [`ef353d46b5a030511d2c1abd088367cd072030e9`](https://github.com/NixOS/nixpkgs/commit/ef353d46b5a030511d2c1abd088367cd072030e9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/26333776309

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519749-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/idwc7l5vh3kfg9wr9rl3c1vdaxw4p7xj-pocket-id-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519749-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/j534s0hdp4qk71y8np9dv6kpc0c85hv5-pocket-id-1.16.0
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocket-id
