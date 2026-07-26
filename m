From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.3 -> 3.0.0
Date: Sun, 26 Jul 2026 12:20:17 +0000
Message-ID: <545284.c5083437302@nixpkgs.nixlore.dev>
In-Reply-To: <545284@nixpkgs.nixlore.dev>
References: <545284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545284#issuecomment-5083437302
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · f217acf10937e0ce5751c946adbcc8385db1eb2f → 9f1df95e8a0f7df5927b71039a646080cd02a870

Expand this for a reproducible command.
```sh
npb --base f217acf10937e0ce5751c946adbcc8385db1eb2f --head c9a4253fa2cd38d042b3126342b28b8a1f731140 --patch c9a4253fa2cd38d042b3126342b28b8a1f731140...9f1df95e8a0f7df5927b71039a646080cd02a870 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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

✅ → ➖ · 1 package
- `key.tests.version`

✅ → ✅ · 1 package
- `key`
