From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] as-tree: fix version scheme
Date: Fri, 24 Jul 2026 02:36:27 +0000
Message-ID: <542399.c5065595807@nixpkgs.nixlore.dev>
In-Reply-To: <542399@nixpkgs.nixlore.dev>
References: <542399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542399#issuecomment-5065595807
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 95bde44920681c8854c2327e6cd2972d53382ff3 → eb88f6df7c2dfb1b1bf5aee92befad460b97e3cc

Expand this for a reproducible command.
```sh
npb --base 95bde44920681c8854c2327e6cd2972d53382ff3 --head d4a57f162b50db6d7e49580a772ccbdb3a1605a4 --patch d4a57f162b50db6d7e49580a772ccbdb3a1605a4...eb88f6df7c2dfb1b1bf5aee92befad460b97e3cc -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `as-tree`

### `aarch64-linux`

✅ → ✅ · 1 package
- `as-tree`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `as-tree`
