From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 11:47:27 +0000
Message-ID: <545442.c5083332267@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5083332267
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 897981fe692a325b05017b1d4f4ad95691b20dfe → e6ad6415696460b7be5053b3301ceac82bd3ed86

Expand this for a reproducible command.
```sh
npb --base 897981fe692a325b05017b1d4f4ad95691b20dfe --head bf07185d121f90cbf924a31538bcfeb23ec20625 --patch bf07185d121f90cbf924a31538bcfeb23ec20625...e6ad6415696460b7be5053b3301ceac82bd3ed86 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 2 packages
- `python313Packages.tinygrad.tests.withRocm`
- `python314Packages.tinygrad.tests.withRocm`

🚫 → 🚫 · 1 package
- `exo`

🚫 → ✅ · 4 packages
- `python313Packages.tinygrad.tests.withCuda`
- `python313Packages.tinygrad`
- `python314Packages.tinygrad.tests.withCuda`
- `python314Packages.tinygrad`

❌ → ✅ · 2 packages
- `python313Packages.gguf`
- `python314Packages.gguf`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `exo`

🚫 → ✅ · 4 packages
- `python313Packages.tinygrad.tests.withCuda`
- `python313Packages.tinygrad`
- `python314Packages.tinygrad.tests.withCuda`
- `python314Packages.tinygrad`

❌ → ✅ · 2 packages
- `python313Packages.gguf`
- `python314Packages.gguf`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `exo`

🚫 → ✅ · 2 packages
- `python313Packages.tinygrad`
- `python314Packages.tinygrad`

❌ → ✅ · 2 packages
- `python313Packages.gguf`
- `python314Packages.gguf`
