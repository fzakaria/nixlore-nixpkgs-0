From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport staging-26.05] shadow: 4.19.4 -> 4.20.4, add tests, modernize
Date: Tue, 24 Nov 2026 13:36:17 +0000
Message-ID: <591949.c7133068653@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949#issuecomment-7133068653
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 67b66aa39b98f1e3d6955c6821937c0692afbd32 → f420b6360b82cd9b8f33883a6c03ac8e8d8b5521
```sh
npb -p shadow -p nixosTests.shadow.system -p python3Packages.pytest-mh -p python3Packages.pytest-ticket -s aarch64-linux -s aarch64-darwin -s x86_64-l1
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ➖ · 1 package
- `shadow.tests.shadow`

✅ → ✅ · 1 package
- `shadow`

➖ → ✅ · 5 packages (4 unique)
- `nixosTests.shadow.system` = `shadow.tests.shadow.system`
- `python3Packages.pytest-mh`
- `python3Packages.pytest-ticket`
- `shadow.tests.shadow.login`

### `aarch64-darwin`

⏩ → ⏩ · 1 package
- `shadow`

➖ → ✅ · 2 packages
- `python3Packages.pytest-mh`
- `python3Packages.pytest-ticket`

➖ → ❔ · 1 package
- `nixosTests.shadow.system`

### `x86_64-linux`

✅ → ➖ · 1 package
- `shadow.tests.shadow`

✅ → ✅ · 1 package
- `shadow`

➖ → ✅ · 5 packages (4 unique)
- `nixosTests.shadow.system` = `shadow.tests.shadow.system`
- `python3Packages.pytest-mh`
- `python3Packages.pytest-ticket`
- `shadow.tests.shadow.login`
