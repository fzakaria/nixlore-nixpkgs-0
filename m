From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Mon, 27 Jul 2026 12:50:48 +0000
Message-ID: <533027.c5091507127@nixpkgs.nixlore.dev>
In-Reply-To: <533027@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#issuecomment-5091507127
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · c6b4f51ed2fe246fe3ab1a6379027334145718f1 → 1a9f7d58921f9ef82d0e8db1a89204d589112dc9

Expand this for a reproducible command.
```sh
npb --base c6b4f51ed2fe246fe3ab1a6379027334145718f1 --head 41b67ed38d55f1b7cce58f162478934d800432c9 --patch 41b67ed38d55f1b7cce58f162478934d800432c9...1a9f7d58921f9ef82d0e8db1a89204d589112dc9 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 1 package
- `ncro`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 1 package
- `ncro`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `ncro`
