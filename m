From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.18 -> 2026.19
Date: Sat, 03 Oct 2026 17:06:28 +0000
Message-ID: <569560.c5971427116@nixpkgs.nixlore.dev>
In-Reply-To: <569560@nixpkgs.nixlore.dev>
References: <569560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569560#issuecomment-5971427116
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f71df24a6c89d6077d3739b6df596319d7c7f99d → 7014b2b99aa1029d4ae20cf464ef6a73fa58ecd5

Expand this for a reproducible command.
```sh
npb --base f71df24a6c89d6077d3739b6df596319d7c7f99d --head fcb5ba6b9df8849c5b04c1b7f34e25d7fece5d13 --patch fcb5ba6b9df8849c5b04c1b7f34e25d7fece5d13...7014b2b99aa1029d4ae20cf464ef6a73fa58ecd5 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
