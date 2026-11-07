From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvm: fix darwin tests with __darwinAllowLocalNetworking = true;
Date: Sat, 07 Nov 2026 02:57:18 +0000
Message-ID: <584250.c6701330914@nixpkgs.nixlore.dev>
In-Reply-To: <584250@nixpkgs.nixlore.dev>
References: <584250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584250#issuecomment-6701330914
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 584250`
Commit: [`82eed85c2bfdf15bdd684d7ac51e85560a8f0443`](https://github.com/NixOS/nixpkgs/commit/82eed85c2bfdf15bdd684d7ac51e85560a8f0443) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82eed85c2bfdf15bdd684d7ac51e85560a8f0443..pull/584250/head))
Merge: [`a8dbc86b3a84e33e5b0ed1f9a9d7d7c64ef65210`](https://github.com/NixOS/nixpkgs/commit/a8dbc86b3a84e33e5b0ed1f9a9d7d7c64ef65210)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/42331165963/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lv3yjhdhq7l0fl7pk35k8lp91fq1symf-zvm-0.9.4-man \
  /nix/store/ws2qdmdva8fzyfa56vyc3mpnsz1v23f3-zvm-0.9.4
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zvm
