From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.7.1 -> 0.13.0
Date: Mon, 27 Jul 2026 12:53:55 +0000
Message-ID: <490008.c5091537512@nixpkgs.nixlore.dev>
In-Reply-To: <490008@nixpkgs.nixlore.dev>
References: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008#issuecomment-5091537512
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 147bfade6ac3294fb5f2cc74da3af3a5ecd6f299 → 50c265eac92e69c42b3615e98ef4d10de5ed4e84

Expand this for a reproducible command.
```sh
npb --base 147bfade6ac3294fb5f2cc74da3af3a5ecd6f299 --head c1ffbe19c8b76882d7b35fcecfddb1003a265218 --patch c1ffbe19c8b76882d7b35fcecfddb1003a265218...50c265eac92e69c42b3615e98ef4d10de5ed4e84 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `fedimint`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

❌ → ❌ · 1 package
- `fedimint`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

✅ → ❌ · 1 package
- `fedimint`
