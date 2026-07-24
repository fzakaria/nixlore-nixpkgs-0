From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: build CLI project directly (re-enable multithreaded building)
Date: Fri, 24 Jul 2026 02:32:32 +0000
Message-ID: <543020.c5065576235@nixpkgs.nixlore.dev>
In-Reply-To: <543020@nixpkgs.nixlore.dev>
References: <543020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543020#issuecomment-5065576235
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · e4221a4c160430e953f1104acee3cf803715a67e → 10ccea5efd3202678ddc8bfa2fb719826ff690e2

Expand this for a reproducible command.
```sh
npb --base e4221a4c160430e953f1104acee3cf803715a67e --head b5d95a3fd3b1b97a2236fe1a19b0a82647af2313 --patch b5d95a3fd3b1b97a2236fe1a19b0a82647af2313...10ccea5efd3202678ddc8bfa2fb719826ff690e2 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `recyclarr`

❌ → ✅ · 1 package
- `recyclarr.tests.version`

### `aarch64-linux`

✅ → ✅ · 1 package
- `recyclarr`

❌ → ✅ · 1 package
- `recyclarr.tests.version`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `recyclarr`

❌ → ✅ · 1 package
- `recyclarr.tests.version`
