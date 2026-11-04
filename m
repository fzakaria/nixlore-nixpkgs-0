From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtapi: backport GCC 14 compilation fix
Date: Wed, 04 Nov 2026 02:14:41 +0000
Message-ID: <582502.c6620702056@nixpkgs.nixlore.dev>
In-Reply-To: <582502@nixpkgs.nixlore.dev>
References: <582502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582502#issuecomment-6620702056
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 3a69d275686c1643b02dfd718b495b109f5f5b80 → b6186d3be0f251b36c1efeb527af66c407c91cb1
```sh
npb -s x86_64-linux -s aarch64-linux --base 3a69d275686c1643b02dfd718b495b109f5f5b80 --head 39c01607942d1f4fe6f2bfb58080e2c76d90dce4 --patch 39c01607942d1f4fe6f2bfb58080e2c76d90dce4...b6186d3be0f251b36c1efeb527af66c407c91cb1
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
- `libtapi`

### `aarch64-linux`

❌ → ✅ · 1 package
- `libtapi`
