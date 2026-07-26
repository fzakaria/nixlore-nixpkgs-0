From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Sun, 26 Jul 2026 21:21:11 +0000
Message-ID: <539280.c5085453181@nixpkgs.nixlore.dev>
In-Reply-To: <539280@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#issuecomment-5085453181
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · bba30a915128f535f5fef7068f71b683873d56b8 → 5791186957b77333f563d22a8be6439cfc9e4354

Expand this for a reproducible command.
```sh
npb --base bba30a915128f535f5fef7068f71b683873d56b8 --head 9acc6884ece717d2d20a485da38fb2fc39d575a0 --patch 9acc6884ece717d2d20a485da38fb2fc39d575a0...5791186957b77333f563d22a8be6439cfc9e4354 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 79 packages (48 unique)
- `haskellPackages.nix-serve-ng`
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-serve-ng`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`
- `lixPackageSets.latest.colmena` = `lixPackageSets.stable.colmena` = `lixPackageSets.lix_2_95.colmena`
- `lixPackageSets.latest.nil` = `lixPackageSets.stable.nil` = `lixPackageSets.lix_2_95.nil`
- `lixPackageSets.latest.nix-direnv` = `lixPackageSets.stable.nix-direnv` = `lixPackageSets.lix_2_95.nix-direnv`
- `lixPackageSets.latest.nix-du` = `lixPackageSets.stable.nix-du` = `lixPackageSets.lix_2_95.nix-du`
- `lixPackageSets.latest.nix-eval-jobs` = `lixPackageSets.stable.nix-eval-jobs` = `lixPackageSets.lix_2_95.nix-eval-jobs`
- `lixPackageSets.latest.nix-fast-build` = `lixPackageSets.stable.nix-fast-build` = `lixPackageSets.lix_2_95.nix-fast-build`
- `lixPackageSets.latest.nix-init` = `lixPackageSets.stable.nix-init` = `lixPackageSets.lix_2_95.nix-init`
- `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixos-anywhere` = `lixPackageSets.stable.nixos-anywhere` = `lixPackageSets.lix_2_95.nixos-anywhere`
- `lixPackageSets.latest.nixos-rebuild-ng` = `lixPackageSets.stable.nixos-rebuild-ng` = `lixPackageSets.lix_2_95.nixos-rebuild-ng`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.latest.nurl` = `lixPackageSets.stable.nurl` = `lixPackageSets.lix_2_95.nurl`
- `lixPackageSets.lix_2_94.colmena`
- `lixPackageSets.lix_2_94.lix`
- `lixPackageSets.lix_2_94.nil`
- `lixPackageSets.lix_2_94.nix-direnv`
- `lixPackageSets.lix_2_94.nix-du`
- `lixPackageSets.lix_2_94.nix-eval-jobs`
- `lixPackageSets.lix_2_94.nix-fast-build`
- `lixPackageSets.lix_2_94.nix-init`
- `lixPackageSets.lix_2_94.nix-serve-ng`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixos-anywhere`
- `lixPackageSets.lix_2_94.nixos-rebuild-ng`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `lixPackageSets.lix_2_94.nurl`
- `lixStatic`
- `lix` = `lixPackageSets.latest.lix` = `lixPackageSets.stable.lix` = `lixPackageSets.lix_2_95.lix`
- `nix-serve-ng`

### `aarch64-linux`

✅ → ✅ · 72 packages (43 unique)
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`
- `lixPackageSets.latest.colmena` = `lixPackageSets.stable.colmena` = `lixPackageSets.lix_2_95.colmena`
- `lixPackageSets.latest.nil` = `lixPackageSets.stable.nil` = `lixPackageSets.lix_2_95.nil`
- `lixPackageSets.latest.nix-direnv` = `lixPackageSets.stable.nix-direnv` = `lixPackageSets.lix_2_95.nix-direnv`
- `lixPackageSets.latest.nix-du` = `lixPackageSets.stable.nix-du` = `lixPackageSets.lix_2_95.nix-du`
- `lixPackageSets.latest.nix-eval-jobs` = `lixPackageSets.stable.nix-eval-jobs` = `lixPackageSets.lix_2_95.nix-eval-jobs`
- `lixPackageSets.latest.nix-fast-build` = `lixPackageSets.stable.nix-fast-build` = `lixPackageSets.lix_2_95.nix-fast-build`
- `lixPackageSets.latest.nix-init` = `lixPackageSets.stable.nix-init` = `lixPackageSets.lix_2_95.nix-init`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixos-anywhere` = `lixPackageSets.stable.nixos-anywhere` = `lixPackageSets.lix_2_95.nixos-anywhere`
- `lixPackageSets.latest.nixos-rebuild-ng` = `lixPackageSets.stable.nixos-rebuild-ng` = `lixPackageSets.lix_2_95.nixos-rebuild-ng`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.latest.nurl` = `lixPackageSets.stable.nurl` = `lixPackageSets.lix_2_95.nurl`
- `lixPackageSets.lix_2_94.colmena`
- `lixPackageSets.lix_2_94.lix`
- `lixPackageSets.lix_2_94.nil`
- `lixPackageSets.lix_2_94.nix-direnv`
- `lixPackageSets.lix_2_94.nix-du`
- `lixPackageSets.lix_2_94.nix-eval-jobs`
- `lixPackageSets.lix_2_94.nix-fast-build`
- `lixPackageSets.lix_2_94.nix-init`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixos-anywhere`
- `lixPackageSets.lix_2_94.nixos-rebuild-ng`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `lixPackageSets.lix_2_94.nurl`
- `lixStatic`
- `lix` = `lixPackageSets.latest.lix` = `lixPackageSets.stable.lix` = `lixPackageSets.lix_2_95.lix`

❌ → ✅ · 7 packages (5 unique)
- `haskellPackages.nix-serve-ng`
- `lixPackageSets.git.nix-serve-ng`
- `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng`
- `lixPackageSets.lix_2_94.nix-serve-ng`
- `nix-serve-ng`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `lixPackageSets.lix_2_94.nix-serve-ng`

🚫 → 🚫 · 1 package
- `lixStatic`

✅ → ✅ · 71 packages (42 unique)
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`
- `lixPackageSets.latest.colmena` = `lixPackageSets.stable.colmena` = `lixPackageSets.lix_2_95.colmena`
- `lixPackageSets.latest.nil` = `lixPackageSets.stable.nil` = `lixPackageSets.lix_2_95.nil`
- `lixPackageSets.latest.nix-direnv` = `lixPackageSets.stable.nix-direnv` = `lixPackageSets.lix_2_95.nix-direnv`
- `lixPackageSets.latest.nix-du` = `lixPackageSets.stable.nix-du` = `lixPackageSets.lix_2_95.nix-du`
- `lixPackageSets.latest.nix-eval-jobs` = `lixPackageSets.stable.nix-eval-jobs` = `lixPackageSets.lix_2_95.nix-eval-jobs`
- `lixPackageSets.latest.nix-fast-build` = `lixPackageSets.stable.nix-fast-build` = `lixPackageSets.lix_2_95.nix-fast-build`
- `lixPackageSets.latest.nix-init` = `lixPackageSets.stable.nix-init` = `lixPackageSets.lix_2_95.nix-init`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixos-anywhere` = `lixPackageSets.stable.nixos-anywhere` = `lixPackageSets.lix_2_95.nixos-anywhere`
- `lixPackageSets.latest.nixos-rebuild-ng` = `lixPackageSets.stable.nixos-rebuild-ng` = `lixPackageSets.lix_2_95.nixos-rebuild-ng`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.latest.nurl` = `lixPackageSets.stable.nurl` = `lixPackageSets.lix_2_95.nurl`
- `lixPackageSets.lix_2_94.colmena`
- `lixPackageSets.lix_2_94.lix`
- `lixPackageSets.lix_2_94.nil`
- `lixPackageSets.lix_2_94.nix-direnv`
- `lixPackageSets.lix_2_94.nix-du`
- `lixPackageSets.lix_2_94.nix-eval-jobs`
- `lixPackageSets.lix_2_94.nix-fast-build`
- `lixPackageSets.lix_2_94.nix-init`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixos-anywhere`
- `lixPackageSets.lix_2_94.nixos-rebuild-ng`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `lixPackageSets.lix_2_94.nurl`
- `lix` = `lixPackageSets.latest.lix` = `lixPackageSets.stable.lix` = `lixPackageSets.lix_2_95.lix`

❌ → ✅ · 6 packages (3 unique)
- `lixPackageSets.git.nix-serve-ng`
- `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng`
- `nix-serve-ng` = `haskellPackages.nix-serve-ng`
