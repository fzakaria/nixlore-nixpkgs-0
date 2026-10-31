From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_113{, -bin}: 1.13.2 -> 1.13.3
Date: Sat, 31 Oct 2026 21:07:51 +0000
Message-ID: <579566.c6549150104@nixpkgs.nixlore.dev>
In-Reply-To: <579566@nixpkgs.nixlore.dev>
References: <579566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579566#issuecomment-6549150104
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the aarch64 failures predate this PR:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 362ea659da6dbb303e102f3bec6f19d304f0f626 → 7501664d738951e1756117f98eeb57ccdbfbfccb

Expand this for a reproducible command.
```sh
npb --base 362ea659da6dbb303e102f3bec6f19d304f0f626 --head 02a188d2a650e18b88f636e14231e61ccb12d2ea --patch 02a188d2a650e18b88f636e14231e61ccb12d2ea...7501664d738951e1756117f98eeb57ccdbfbfccb -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages (2 unique)
- `julia-bin` = `julia_113-bin` = `julia-stable-bin`
- `julia` = `julia_113` = `julia-stable`

### `aarch64-linux`

❌ → ❌ · 3 packages (1 unique)
- `julia` = `julia_113` = `julia-stable`

✅ → ✅ · 3 packages (1 unique)
- `julia-bin` = `julia_113-bin` = `julia-stable-bin`

### `aarch64-darwin`

❌ → ❌ · 3 packages (1 unique)
- `julia` = `julia_113` = `julia-stable`

✅ → ✅ · 3 packages (1 unique)
- `julia-bin` = `julia_113-bin` = `julia-stable-bin`
