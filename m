From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0 (Darwin: 2026.6.822.0)
Date: Mon, 27 Jul 2026 12:46:34 +0000
Message-ID: <542553.c5091464711@nixpkgs.nixlore.dev>
In-Reply-To: <542553@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553#issuecomment-5091464711
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 52f703d660668fc0d51de840b87eb47b16f4fbc1 → 4dabb067c738a08711bacadcacbd3858fb7f5fe1

Expand this for a reproducible command.
```sh
npb --base 52f703d660668fc0d51de840b87eb47b16f4fbc1 --head 2350bde469c4f37c24ab8cd598f751e653a5f21e --patch 2350bde469c4f37c24ab8cd598f751e653a5f21e...4dabb067c738a08711bacadcacbd3858fb7f5fe1 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `cloudflare-warp`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `cloudflare-warp`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `cloudflare-warp`
