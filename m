From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Tue, 21 Jul 2026 18:05:30 +0000
Message-ID: <539280.c5037402717@nixpkgs.nixlore.dev>
In-Reply-To: <539280@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#issuecomment-5037402717
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 26426a9ad1c5cebe35b163a94152065a7b9d1413 → 17a97c09e0d9467dd191a2cfbc800c2a984b5f1b

Expand this for a reproducible command.
```sh
npb --base 26426a9ad1c5cebe35b163a94152065a7b9d1413 --head 9acc6884ece717d2d20a485da38fb2fc39d575a0 --patch 9acc6884ece717d2d20a485da38fb2fc39d575a0...17a97c09e0d9467dd191a2cfbc800c2a984b5f1b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 103 packages (55 unique)
- `haskellPackages.nix-serve-ng`
- `lix.tests.installer` = `lixPackageSets.latest.lix.tests.installer` = `lixPackageSets.stable.lix.tests.installer` = `lixPackageSets.lix_2_95.lix.tests.installer`
- `lix.tests.misc` = `lixPackageSets.latest.lix.tests.misc` = `lixPackageSets.stable.lix.tests.misc` = `lixPackageSets.lix_2_95.lix.tests.misc`
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix.tests.installer`
- `lixPackageSets.git.lix.tests.misc`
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
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl` = `lixPackageSets.latest.nixos-rebuild-ng.tests.repl` = `lixPackageSets.stable.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_94.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.repl`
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
- `lixPackageSets.lix_2_94.lix.tests.installer`
- `lixPackageSets.lix_2_94.lix.tests.misc`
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
- `nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng` = `haskellPackages.nix-serve-ng.tests.lix` = `lixPackageSets.git.nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng.tests.lix` = `lixPackageSets.stable.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_94.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_95.nix-serve-ng.tests.lix`
- `nix-serve-ng`

### `aarch64-linux`

✅ → ✅ · 83 packages (47 unique)
- `lix.tests.misc` = `lixPackageSets.latest.lix.tests.misc` = `lixPackageSets.stable.lix.tests.misc` = `lixPackageSets.lix_2_95.lix.tests.misc`
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix.tests.misc`
- `lixPackageSets.git.lix`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl` = `lixPackageSets.latest.nixos-rebuild-ng.tests.repl` = `lixPackageSets.stable.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_94.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.repl`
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
- `lixPackageSets.lix_2_94.lix.tests.misc`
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

❌ → ✅ · 14 packages (5 unique)
- `haskellPackages.nix-serve-ng`
- `lixPackageSets.git.nix-serve-ng`
- `lixPackageSets.lix_2_94.nix-serve-ng`
- `nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng` = `haskellPackages.nix-serve-ng.tests.lix` = `lixPackageSets.git.nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng.tests.lix` = `lixPackageSets.stable.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_94.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_95.nix-serve-ng.tests.lix`
- `nix-serve-ng`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `lixStatic`

✅ → ✅ · 76 packages (43 unique)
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
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl` = `lixPackageSets.latest.nixos-rebuild-ng.tests.repl` = `lixPackageSets.stable.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_94.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.repl`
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

❌ → ✅ · 14 packages (4 unique)
- `lixPackageSets.git.nix-serve-ng`
- `lixPackageSets.lix_2_94.nix-serve-ng`
- `nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng` = `lixPackageSets.stable.nix-serve-ng` = `lixPackageSets.lix_2_95.nix-serve-ng` = `haskellPackages.nix-serve-ng.tests.lix` = `lixPackageSets.git.nix-serve-ng.tests.lix` = `lixPackageSets.latest.nix-serve-ng.tests.lix` = `lixPackageSets.stable.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_94.nix-serve-ng.tests.lix` = `lixPackageSets.lix_2_95.nix-serve-ng.tests.lix`
- `nix-serve-ng` = `haskellPackages.nix-serve-ng`

❔ → ❔ · 6 packages (3 unique)
- `lix.tests.misc` = `lixPackageSets.latest.lix.tests.misc` = `lixPackageSets.stable.lix.tests.misc` = `lixPackageSets.lix_2_95.lix.tests.misc`
- `lixPackageSets.git.lix.tests.misc`
- `lixPackageSets.lix_2_94.lix.tests.misc`
