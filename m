From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubus: unstable-202-10-17 -> 0-unstable-2025-10-17
Date: Mon, 27 Jul 2026 12:43:05 +0000
Message-ID: <545667.c5091429975@nixpkgs.nixlore.dev>
In-Reply-To: <545667@nixpkgs.nixlore.dev>
References: <545667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545667#issuecomment-5091429975
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 94a9730314351929f8e4ca5dd28d461f87e7ba76 → c66a333e1ee03d9948895262eb98be615d78e0ac

Expand this for a reproducible command.
```sh
npb --base 94a9730314351929f8e4ca5dd28d461f87e7ba76 --head e6994d7d894f827e2a675e6bc5d2e1370f6132ea --patch e6994d7d894f827e2a675e6bc5d2e1370f6132ea...c66a333e1ee03d9948895262eb98be615d78e0ac -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `netifd`
- `ubus`
- `udebug`
- `uhttpd`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `netifd`
- `ubus`
- `udebug`
- `uhttpd`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `udebug`

✅ → ✅ · 2 packages
- `ubus`
- `uhttpd`
