From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: enable aarch64-darwin build
Date: Thu, 23 Jul 2026 19:32:49 +0000
Message-ID: <543229.c5062532308@nixpkgs.nixlore.dev>
In-Reply-To: <543229@nixpkgs.nixlore.dev>
References: <543229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543229#issuecomment-5062532308
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 16db72fa758dc651be6e6a24ad64d16561521ec9 → 77acff089665b123fad0bfb44549f4879fab13d6

Expand this for a reproducible command.
```sh
npb --base 16db72fa758dc651be6e6a24ad64d16561521ec9 --head 3a859ae533dc6da36489fdfbf032d6c0bf48a822 --patch 3a859ae533dc6da36489fdfbf032d6c0bf48a822...77acff089665b123fad0bfb44549f4879fab13d6 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `foundationdb`
- `python313Packages.foundationdb`
- `python314Packages.foundationdb`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `foundationdb`
- `python313Packages.foundationdb`
- `python314Packages.foundationdb`

### `aarch64-darwin`

⏩ → ✅ · 3 packages
- `foundationdb`
- `python313Packages.foundationdb`
- `python314Packages.foundationdb`
