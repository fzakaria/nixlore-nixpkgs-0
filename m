From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Mon, 27 Jul 2026 12:45:31 +0000
Message-ID: <542991.c5091454213@nixpkgs.nixlore.dev>
In-Reply-To: <542991@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#issuecomment-5091454213
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · c2809ca95b82bef1a29b77c0c723026c95fcff30 → adbbf1e66e51718340c04d34a05341066c0ed53c

Expand this for a reproducible command.
```sh
npb --base c2809ca95b82bef1a29b77c0c723026c95fcff30 --head d6c4df4d2d99e64d02ef68583376da5cbeb0a8c0 --patch d6c4df4d2d99e64d02ef68583376da5cbeb0a8c0...adbbf1e66e51718340c04d34a05341066c0ed53c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `tests.writers.simple.nu`

➖ → ✅ · 1 package
- `tests.writers.simple.nuDocComment`

### `aarch64-linux`

✅ → ✅ · 1 package
- `tests.writers.simple.nu`

➖ → ✅ · 1 package
- `tests.writers.simple.nuDocComment`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `tests.writers.simple.nu`

➖ → ✅ · 1 package
- `tests.writers.simple.nuDocComment`
