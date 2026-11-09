From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aqlprofile: modernize
Date: Mon, 09 Nov 2026 13:09:40 +0000
Message-ID: <572010.c6740859721@nixpkgs.nixlore.dev>
In-Reply-To: <572010@nixpkgs.nixlore.dev>
References: <572010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572010#issuecomment-6740859721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · e1f91b8af7afec7714d6e64faaeb55ed708d325f → 7a04dc853ca174aa9cf7276b6b70c7acd217ff82
```sh
npb -s x86_64-linux --base e1f91b8af7afec7714d6e64faaeb55ed708d325f --head 4e40d27304b9260b0ab7ba3b71c02ecd0b7e6df7 --patch 4e40d27304b9260b0ab7ba3b71c02ecd0b7e6df7...7a04dc853ca174aa9cf7276b6b70c7acd217ff82
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `opensplatWithRocm`
- `rocmPackages.rccl.tests.rccl`

✅ → ✅ · 10 packages (8 unique)
- `python313Packages.torchWithRocm.tests.tester-compileRocm` = `python314Packages.torchWithRocm.tests.tester-compileRocm`
- `python313Packages.torchWithRocm.tests.tester-rocmAvailable` = `python314Packages.torchWithRocm.tests.tester-rocmAvailable`
- `python313Packages.torchWithRocm`
- `python314Packages.torchWithRocm`
- `rocmPackages.aqlprofile`
- `rocmPackages.rccl`
- `rocmPackages.rocprofiler-sdk`
- `rocmPackages.rocprofiler`
