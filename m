From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.3 -> 3.0.0
Date: Sun, 26 Jul 2026 11:55:38 +0000
Message-ID: <545284.c5083357261@nixpkgs.nixlore.dev>
In-Reply-To: <545284@nixpkgs.nixlore.dev>
References: <545284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545284#issuecomment-5083357261
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3f3869661092ebeab3cf2ba1b4f215c950090aac → f6f8102be7039931b61dfdf4dd2457175c3caecb

Expand this for a reproducible command.
```sh
npb --base 3f3869661092ebeab3cf2ba1b4f215c950090aac --head c9a4253fa2cd38d042b3126342b28b8a1f731140 --patch c9a4253fa2cd38d042b3126342b28b8a1f731140...f6f8102be7039931b61dfdf4dd2457175c3caecb -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `key.tests.version`

✅ → ✅ · 1 package
- `key`

### `aarch64-linux`

✅ → ➖ · 1 package
- `key.tests.version`

✅ → ✅ · 1 package
- `key`

### `aarch64-darwin`

✅ → ❌ · 1 package
- `key`

✅ → ➖ · 1 package
- `key.tests.version`
