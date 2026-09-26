From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Sat, 26 Sep 2026 08:08:18 +0000
Message-ID: <554653.c5844492442@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5844492442
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex I'm pretty sure all the failures here are pre-existing. From your perspective, what's left before this can get merged?

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 34ca302a9572963c02e385c056be37c85ff51b77 → b9cba33d74a9ac677a51543f9f81deed8a31628c

Expand this for a reproducible command.
```sh
npb --base 34ca302a9572963c02e385c056be37c85ff51b77 --head b9cba33d74a9ac677a51543f9f81deed8a31628c -p pypy3 -p pypy310 -p pypy310Packages.hatchling -p pypy310Packages.poetry-core -p pypy310Packages.tomlkit -p pypy311 -p pypy311Packages.hatchling -p pypy311Packages.poetry-core -p pypy311Packages.tomlkit -p pypy3Packages.hatchling -p pypy3Packages.poetry-core -p pypy3Packages.tomlkit -p python3 -p python311 -p python311Packages.hatchling -p python311Packages.poetry-core -p python311Packages.tomlkit -p python312 -p python312Packages.hatchling -p python312Packages.poetry-core -p python312Packages.tomlkit -p python313 -p python313Packages.hatchling -p python313Packages.poetry-core -p python313Packages.tomlkit -p python314 -p python314Packages.hatchling -p python314Packages.poetry-core -p python314Packages.tomlkit -p python315 -p python315Packages.hatchling -p python315Packages.poetry-core -p python315Packages.tomlkit -p python3Packages.hatchling -p python3Packages.poetry-core -p python3Packages.tomlkit -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 6 packages (4 unique)
- `python3.tests.nixenv` = `python314.tests.nixenv`
- `python3.tests.plain-venv` = `python314.tests.plain-venv`
- `python315.tests.nixenv`
- `python315.tests.plain-venv`

✅ → ✅ · 101 packages (80 unique)
- `pypy3.tests.nixenv-venv` = `pypy311.tests.nixenv-venv`
- `pypy3.tests.nixenv` = `pypy311.tests.nixenv`
- `pypy3.tests.plain` = `pypy311.tests.plain`
- `pypy3.tests.test-pythonPackagesExtensions` = `pypy311.tests.test-pythonPackagesExtensions`
- `pypy310.tests.nixenv-venv`
- `pypy310.tests.nixenv`
- `pypy310.tests.plain`
- `pypy310`
- `pypy3Packages.hatchling` = `pypy311Packages.hatchling`
- `pypy3Packages.poetry-core` = `pypy311Packages.poetry-core`
- `pypy3Packages.tomlkit` = `pypy311Packages.tomlkit`
- `pypy3` = `pypy311`
- `python3.tests.condaExamplePackage` = `python314.tests.condaExamplePackage`
- `python3.tests.editable-script` = `python314.tests.editable-script`
- `python3.tests.nixenv-venv` = `python314.tests.nixenv-venv`
- `python3.tests.nixenv-virtualenv` = `python314.tests.nixenv-virtualenv`
- `python3.tests.pkg-config` = `python314.tests.pkg-config`
- `python3.tests.plain` = `python314.tests.plain`
- `python3.tests.test-packageOverrides` = `python314.tests.test-packageOverrides`
- `python3.tests.test-pythonPackagesExtensions` = `python314.tests.test-pythonPackagesExtensions`
- `python3.tests.tkinter` = `python314.tests.tkinter`
- `python311.tests.condaExamplePackage`
- `python311.tests.cpython-gdb`
- `python311.tests.editable-script`
- `python311.tests.nix-pythonprefix-mypy`
- `python311.tests.nixenv-venv`
- `python311.tests.nixenv-virtualenv`
- `python311.tests.nixenv`
- `python311.tests.pkg-config`
- `python311.tests.plain-venv`
- `python311.tests.plain`
- `python311.tests.test-pythonPackagesExtensions`
- `python311.tests.tkinter`
- `python311Packages.hatchling`
- `python311Packages.poetry-core`
- `python311Packages.tomlkit`
- `python311`
- `python312.tests.condaExamplePackage`
- `python312.tests.cpython-gdb`
- `python312.tests.editable-script`
- `python312.tests.nix-pythonprefix-mypy`
- `python312.tests.nixenv-venv`
- `python312.tests.nixenv-virtualenv`
- `python312.tests.nixenv`
- `python312.tests.pkg-config`
- `python312.tests.plain-venv`
- `python312.tests.plain`
- `python312.tests.test-packageOverrides`
- `python312.tests.test-pythonPackagesExtensions`
- `python312.tests.tkinter`
- `python312Packages.hatchling`
- `python312Packages.poetry-core`
- `python312Packages.tomlkit`
- `python312`
- `python313.tests.condaExamplePackage`
- `python313.tests.editable-script`
- `python313.tests.nixenv-venv`
- `python313.tests.nixenv-virtualenv`
- `python313.tests.nixenv`
- `python313.tests.pkg-config`
- `python313.tests.plain-venv`
- `python313.tests.plain`
- `python313.tests.test-packageOverrides`
- `python313.tests.test-pythonPackagesExtensions`
- `python313.tests.tkinter`
- `python313Packages.hatchling`
- `python313Packages.poetry-core`
- `python313Packages.tomlkit`
- `python313`
- `python315.tests.editable-script`
- `python315.tests.nixenv-venv`
- `python315.tests.pkg-config`
- `python315.tests.plain`
- `python315.tests.test-pythonPackagesExtensions`
- `python315Packages.hatchling`
- `python315`
- `python3Packages.hatchling` = `python314Packages.hatchling`
- `python3Packages.poetry-core` = `python314Packages.poetry-core`
- `python3Packages.tomlkit` = `python314Packages.tomlkit`
- `python3` = `python314`

➖ → ✅ · 15 packages (11 unique)
- `pypy3Packages.poetry-core.tests.withChecks` = `pypy311Packages.poetry-core.tests.withChecks`
- `pypy3Packages.tomlkit.tests.withChecks` = `pypy311Packages.tomlkit.tests.withChecks`
- `python311Packages.poetry-core.tests.withChecks`
- `python311Packages.tomlkit.tests.withChecks`
- `python312Packages.poetry-core.tests.withChecks`
- `python312Packages.tomlkit.tests.withChecks`
- `python313Packages.poetry-core.tests.withChecks`
- `python313Packages.tomlkit.tests.withChecks`
- `python315Packages.tomlkit.tests.withChecks`
- `python3Packages.poetry-core.tests.withChecks` = `python314Packages.poetry-core.tests.withChecks`
- `python3Packages.tomlkit.tests.withChecks` = `python314Packages.tomlkit.tests.withChecks`

❔ → ✅ · 2 packages
- `python315Packages.poetry-core`
- `python315Packages.tomlkit`

❔ → ❔ · 15 packages (13 unique)
- `pypy3.tests.editable-script` = `pypy311.tests.editable-script`
- `pypy3.tests.test-packageOverrides` = `pypy311.tests.test-packageOverrides`
- `pypy310.tests.editable-script`
- `pypy310.tests.test-packageOverrides`
- `pypy310.tests.test-pythonPackagesExtensions`
- `pypy310Packages.hatchling`
- `pypy310Packages.poetry-core`
- `pypy310Packages.tomlkit`
- `python311.tests.test-packageOverrides`
- `python315.tests.condaExamplePackage`
- `python315.tests.nixenv-virtualenv`
- `python315.tests.test-packageOverrides`
- `python315.tests.tkinter`

➖ → ❔ · 3 packages
- `pypy310Packages.poetry-core.tests.withChecks`
- `pypy310Packages.tomlkit.tests.withChecks`
- `python315Packages.poetry-core.tests.withChecks`
