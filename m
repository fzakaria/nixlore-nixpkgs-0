From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupatch: provide ed at runtime, enable tests on musl
Date: Fri, 20 Nov 2026 22:13:39 +0000
Message-ID: <591011.c7051886054@nixpkgs.nixlore.dev>
In-Reply-To: <591011@nixpkgs.nixlore.dev>
References: <591011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591011#issuecomment-7051886054
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · a4758161fa744ea0c4dc3a1abfae9f4ccc3310c4 → 1099f1293d23c9f0aa93a754f82ed6191d3c4a7b
```sh
npb -p gnupatch -p pkgsMusl.gnupatch -s x86_64-linux -s aarch64-linux --base a4758161fa744ea0c4dc3a1abfae9f4ccc3310c4 --head 1099f1293d23c9f0aa93a754f82ed6191d3c4a7b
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
- `gnupatch`
- `pkgsMusl.gnupatch`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `gnupatch`
- `pkgsMusl.gnupatch`
