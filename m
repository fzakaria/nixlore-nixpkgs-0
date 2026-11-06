From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.20 -> 2026.21
Date: Fri, 06 Nov 2026 17:16:10 +0000
Message-ID: <584085.c6690852724@nixpkgs.nixlore.dev>
In-Reply-To: <584085@nixpkgs.nixlore.dev>
References: <584085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584085#issuecomment-6690852724
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b9e0c34958f3394cc2d23ddcf760ceefc6574b22 → f931ffe52e416f10697f48e491f1c3c556e2469c

Expand this for a reproducible command.
```sh
npb --base b9e0c34958f3394cc2d23ddcf760ceefc6574b22 --head edcdc920da4ffab5cb32456566d7aea655f6c3e4 --patch edcdc920da4ffab5cb32456566d7aea655f6c3e4...f931ffe52e416f10697f48e491f1c3c556e2469c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
