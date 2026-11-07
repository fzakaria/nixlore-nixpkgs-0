From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimstack: init at 1.1.0
Date: Sat, 07 Nov 2026 10:41:00 +0000
Message-ID: <581142.c6705743763@nixpkgs.nixlore.dev>
In-Reply-To: <581142@nixpkgs.nixlore.dev>
References: <581142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581142#issuecomment-6705743763
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581142`
Commit: [`06e32203102497c3f50d942778688afd2cec8b67`](https://github.com/NixOS/nixpkgs/commit/06e32203102497c3f50d942778688afd2cec8b67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06e32203102497c3f50d942778688afd2cec8b67..pull/581142/head))
Merge: [`3f783da6169a8474a2d5971b2299b5315bfffe1d`](https://github.com/NixOS/nixpkgs/commit/3f783da6169a8474a2d5971b2299b5315bfffe1d)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42363417764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/r4mlxyh10r90qbcirmj54xikzdmqbag4-rimstack-1.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rimstack

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- rimstack
