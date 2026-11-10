From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.mscclpp: modernize
Date: Tue, 10 Nov 2026 01:26:18 +0000
Message-ID: <572001.c6756233522@nixpkgs.nixlore.dev>
In-Reply-To: <572001@nixpkgs.nixlore.dev>
References: <572001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572001#issuecomment-6756233522
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 358f5d34056c56486f50b65d43f0e674e4162e1d → f60b948dcf919ad4173335b627bb270cfabd2494
```sh
npb -s x86_64-linux --base 358f5d34056c56486f50b65d43f0e674e4162e1d --head cb35cdcc5c22a94bfe1efbb60d9292c931f6dc94 --patch cb35cdcc5c22a94bfe1efbb60d9292c931f6dc94...f60b948dcf919ad4173335b627bb270cfabd2494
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

✅ → ✅ · 9 packages (7 unique)
- `python313Packages.torchWithRocm.tests.tester-compileRocm` = `python314Packages.torchWithRocm.tests.tester-compileRocm`
- `python313Packages.torchWithRocm.tests.tester-rocmAvailable` = `python314Packages.torchWithRocm.tests.tester-rocmAvailable`
- `python313Packages.torchWithRocm`
- `python314Packages.torchWithRocm`
- `rocmPackages.mscclpp`
- `rocmPackages.rccl`
- `rocmPackages.rocprofiler-sdk`
