From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Sat, 05 Sep 2026 22:31:17 +0000
Message-ID: <558890.c5555228656@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#issuecomment-5555228656
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558890`
Commit: [`93ef0849238e11d17a21345c60eaba9cab544adb`](https://github.com/NixOS/nixpkgs/commit/93ef0849238e11d17a21345c60eaba9cab544adb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93ef0849238e11d17a21345c60eaba9cab544adb..pull/558890/head))
Merge: [`28b144b2cdfc099a8f46d4282cc0a570d271c2cf`](https://github.com/NixOS/nixpkgs/commit/28b144b2cdfc099a8f46d4282cc0a570d271c2cf)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33995599500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/cgy1mza2phm1zzl3dcvynklnbd9gnmw6-aeson-typescript-0.6.4.0 \
  /nix/store/fxvnw38llw4j49m92s9yygwlpnf9ji95-aeson-typescript-0.6.4.0-doc \
  /nix/store/lm1mdbbwvcxsdc1brb34khjnx3dz1cg4-typescript-7.0.2 \
  /nix/store/2jigyv3y2mnnw6wfr2v666430946qjy2-servant-typescript-0.1.0.3-doc \
  /nix/store/bf7bkb1vsipcb7y8f23jp94b8a4ajmpg-servant-typescript-0.1.0.3 \
  /nix/store/x2w4bb7d1akjwxvhglyc3bd9zxgfwz4g-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/jv32w2hn2rf9807ibw04c6yv828jbxs3-servant-typescript-0.1.0.3 \
  /nix/store/d2qr48ha7rb696cv5ai4c6waf7bxy115-aeson-typescript-0.6.4.0-doc \
  /nix/store/rps6s0hsbs5vlbbc4lag9azw44qay5bh-typescript-7.0.2 \
  /nix/store/j17ca5f3622xkichc0m3h0qc1xpmz78h-servant-typescript-0.1.0.3-doc \
  /nix/store/f9fh18c0qj4yg99126mmmqnrbc49ksg6-aeson-typescript-0.6.4.0 \
  /nix/store/rhkdaqd4r043579d1i4340v2zwz4swji-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/751cqz5qgxdh4mbm1fy7wijiryckia9a-aeson-typescript-0.6.4.0 \
  /nix/store/za15bl8pnsfrnr7vvppqaqswz389nfl8-typescript-7.0.2 \
  /nix/store/5qwzg29rwzncpvd7b1s4gb3bp29cjyz8-nixpkgs-manual-26.11 \
  /nix/store/fj2y4vwza2wa3xcqz28w59724cbx7kqw-aeson-typescript-0.6.4.0-doc \
  /nix/store/g5m3byz47ssxyy53d12vhxy82p7lclv5-servant-typescript-0.1.0.3-doc \
  /nix/store/28zzxbi62p1fz6102cq510frwzvjlzny-servant-typescript-0.1.0.3
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- nixpkgs-manual
- typescript (typescript_7)

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- nixpkgs-manual
- typescript (typescript_7)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- nixpkgs-manual
- typescript (typescript_7)
