From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: drop redundant glslang header patch
Date: Mon, 26 Oct 2026 23:08:33 +0000
Message-ID: <579412.c6429471182@nixpkgs.nixlore.dev>
In-Reply-To: <579412@nixpkgs.nixlore.dev>
References: <579412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579412#issuecomment-6429471182
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b19dce1d9d0f3c55d9fefceda6e82a10e5245b28 → c06777ae8166bab91301457cc3a41cd3b871e555

Expand this for a reproducible command.
```sh
npb --base b19dce1d9d0f3c55d9fefceda6e82a10e5245b28 --head b19dce1d9d0f3c55d9fefceda6e82a10e5245b28 --patch b19dce1d9d0f3c55d9fefceda6e82a10e5245b28...c06777ae8166bab91301457cc3a41cd3b871e555 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `kitty.tests.default`
- `kitty`
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `kitty.tests.default`
- `kitty`
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `kitty`
- `shader-slang.tests.hello`
- `shader-slang`
