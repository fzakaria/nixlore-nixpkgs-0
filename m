From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: mypy -> ty
Date: Fri, 04 Dec 2026 18:11:27 +0000
Message-ID: <597490.c7420048814@nixpkgs.nixlore.dev>
In-Reply-To: <597490@nixpkgs.nixlore.dev>
References: <597490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597490#issuecomment-7420048814
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 9f4a302d8674fab51053e21915304e59ee9eb9b9 → 3fca8367d4450085df38dfa80afa7197bd18fb77
```sh
npb -s x86_64-linux -s aarch64-linux --base 9f4a302d8674fab51053e21915304e59ee9eb9b9 --head f0528e716932ff648cb9554d7de875ae153ab2b0 --patch f0528e716932ff648cb9554d7de875ae153ab2b0...3fca8367d4450085df38dfa80afa7197bd18fb77
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 42 packages (14 unique)
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.latest.nixos-rebuild-ng` = `lixPackageSets.stable.nixos-rebuild-ng` = `lixPackageSets.lix_2_95.nixos-rebuild-ng`
- `lixPackageSets.lix_2_96.nixos-rebuild-ng`
- `nixos-rebuild-ng.tests.linters` = `lixPackageSets.git.nixos-rebuild-ng.tests.linters` = `lixPackageSets.latest.nixos-rebuild-ng.tests.linters` = `lixPackageSets.stable.nixos-rebuild-ng.tests.linters` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.linters` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.linters`
- `nixos-rebuild-ng.tests.nixos-rebuild-specialisations` = `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-specialisations` = `lixPackageSets.latest.nixos-rebuild-ng.tests.nixos-rebuild-specialisations` = `lixPackageSets.stable.nixos-rebuild-ng.tests.nixos-rebuild-specialisations` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.nixos-rebuild-specialisations` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.nixos-rebuild-specialisations`
- `nixos-rebuild-ng.tests.nixos-rebuild-store-path` = `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-store-path` = `lixPackageSets.latest.nixos-rebuild-ng.tests.nixos-rebuild-store-path` = `lixPackageSets.stable.nixos-rebuild-ng.tests.nixos-rebuild-store-path` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.nixos-rebuild-store-path` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.nixos-rebuild-store-path`
- `nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.latest.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.stable.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.nixos-rebuild-target-host`
- `nixos-rebuild-ng.tests.repl` = `lixPackageSets.git.nixos-rebuild-ng.tests.repl` = `lixPackageSets.latest.nixos-rebuild-ng.tests.repl` = `lixPackageSets.stable.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.repl`
- `nixos-rebuild-ng`
- `tests.nixos-functions.nixos-test`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`

### `aarch64-linux`

✅ → ✅ · 30 packages (12 unique)
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.latest.nixos-rebuild-ng` = `lixPackageSets.stable.nixos-rebuild-ng` = `lixPackageSets.lix_2_95.nixos-rebuild-ng`
- `lixPackageSets.lix_2_96.nixos-rebuild-ng`
- `nixos-rebuild-ng.tests.linters` = `lixPackageSets.git.nixos-rebuild-ng.tests.linters` = `lixPackageSets.latest.nixos-rebuild-ng.tests.linters` = `lixPackageSets.stable.nixos-rebuild-ng.tests.linters` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.linters` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.linters`
- `nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.latest.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.stable.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.nixos-rebuild-target-host` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.nixos-rebuild-target-host`
- `nixos-rebuild-ng.tests.repl` = `lixPackageSets.git.nixos-rebuild-ng.tests.repl` = `lixPackageSets.latest.nixos-rebuild-ng.tests.repl` = `lixPackageSets.stable.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_95.nixos-rebuild-ng.tests.repl` = `lixPackageSets.lix_2_96.nixos-rebuild-ng.tests.repl`
- `nixos-rebuild-ng`
- `tests.nixos-functions.nixos-test`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`
