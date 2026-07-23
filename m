From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix libxkbcommon runtime lookup
Date: Thu, 23 Jul 2026 15:44:18 +0000
Message-ID: <543444.c5060424621@nixpkgs.nixlore.dev>
In-Reply-To: <543444@nixpkgs.nixlore.dev>
References: <543444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543444#issuecomment-5060424621
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · d8f20d0280d0ce2859d77b099f3085bcec7506ab → ec5218c4b6574091ed3e29e5858d57ae6d924542

Expand this for a reproducible command.
```sh
npb --base d8f20d0280d0ce2859d77b099f3085bcec7506ab --head 7267c55255cdc13cfda3174fc4cc3a84ec37b3f8 --patch 7267c55255cdc13cfda3174fc4cc3a84ec37b3f8...ec5218c4b6574091ed3e29e5858d57ae6d924542 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `kitty.tests.default`
- `kitty`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `kitty.tests.default`
- `kitty`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `kitty`
