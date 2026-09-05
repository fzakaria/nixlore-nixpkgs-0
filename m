From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sat, 05 Sep 2026 10:35:41 +0000
Message-ID: <528328.c5551207023@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-5551207023
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 528328`
Commit: [`56e70d660f6c5a0c51423212bd7cc94469c660e3`](https://github.com/NixOS/nixpkgs/commit/56e70d660f6c5a0c51423212bd7cc94469c660e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56e70d660f6c5a0c51423212bd7cc94469c660e3..pull/528328/head))
Merge: [`6e5f10e18bae8b1078d287a1dbbff76a9056ec45`](https://github.com/NixOS/nixpkgs/commit/6e5f10e18bae8b1078d287a1dbbff76a9056ec45)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/33960908782/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yxkycvhh1dsfczbkma12a6lawy5gsk7d-python3.14-steamworkspy-1.6.5-unstable-2026-06-18 \
  /nix/store/9x177nms7gv8k781anxy51vv24i4whw8-python3.14-steamworkspy-1.6.5-unstable-2026-06-18-dist \
  /nix/store/ssgadk039mlrphr1qsagbxw525x7f21c-python3.13-steamworkspy-1.6.5-unstable-2026-06-18-dist \
  /nix/store/5mq2bisn1xifkl796b4sr6gfw6i6y260-python3.13-steamworkspy-1.6.5-unstable-2026-06-18 \
  /nix/store/r7fg5k1r7bxcs3vd43mbrxljm083pqdf-rimsort-1.13.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.steamworkspy
- python314Packages.steamworkspy
- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
