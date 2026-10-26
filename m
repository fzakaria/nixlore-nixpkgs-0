From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.19 -> 2026.20
Date: Mon, 26 Oct 2026 12:38:28 +0000
Message-ID: <579034.c6416189617@nixpkgs.nixlore.dev>
In-Reply-To: <579034@nixpkgs.nixlore.dev>
References: <579034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579034#issuecomment-6416189617
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 883d1a1023ecf2f81dd7d4c41b476ebb38d2ed78 → 10d9b4939fa777ef3452a5388c379a6536008ef7

Expand this for a reproducible command.
```sh
npb --base 883d1a1023ecf2f81dd7d4c41b476ebb38d2ed78 --head d8df804980a37d1f96e0dc98989c97caf7b8acbf --patch d8df804980a37d1f96e0dc98989c97caf7b8acbf...10d9b4939fa777ef3452a5388c379a6536008ef7 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
