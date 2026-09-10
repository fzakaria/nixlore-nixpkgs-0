From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.redisvl: 0.26.0 -> 0.27.1; python3Packages.redi-om: unbreak
Date: Thu, 10 Sep 2026 02:33:47 +0000
Message-ID: <560986.c5611786619@nixpkgs.nixlore.dev>
In-Reply-To: <560986@nixpkgs.nixlore.dev>
References: <560986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560986#issuecomment-5611786619
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 2aa6a21607944015c30550aa51629642373e5451 → 5d9d67cc82917aadc4d36261ebdc3057b1534a39

Expand this for a reproducible command.
```sh
npb --base 2aa6a21607944015c30550aa51629642373e5451 --head f14d1e3e3efe1abbe3bcb7a5032d50ffca7fd444 --patch f14d1e3e3efe1abbe3bcb7a5032d50ffca7fd444...5d9d67cc82917aadc4d36261ebdc3057b1534a39 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `python313Packages.redisvl`
- `python314Packages.redisvl`

🚫 → ✅ · 2 packages
- `python313Packages.gptcache`
- `python314Packages.gptcache`

❌ → ✅ · 2 packages
- `python313Packages.redis-om`
- `python314Packages.redis-om`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.redisvl`
- `python314Packages.redisvl`

🚫 → ✅ · 2 packages
- `python313Packages.gptcache`
- `python314Packages.gptcache`

❌ → ✅ · 2 packages
- `python313Packages.redis-om`
- `python314Packages.redis-om`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.redisvl`
- `python314Packages.redisvl`

🚫 → ✅ · 2 packages
- `python313Packages.gptcache`
- `python314Packages.gptcache`

❌ → ✅ · 2 packages
- `python313Packages.redis-om`
- `python314Packages.redis-om`
