From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blazesym-c: fix build on aarch64-linux
Date: Sat, 14 Nov 2026 03:00:36 +0000
Message-ID: <587938.c6870619729@nixpkgs.nixlore.dev>
In-Reply-To: <587938@nixpkgs.nixlore.dev>
References: <587938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587938#issuecomment-6870619729
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 4eebe2e65f4d1ba9afcb165b2e6b91743488e37c → 1bd824d4af7c8f99002473991c03ccb810e38513
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 4eebe2e65f4d1ba9afcb165b2e6b91743488e37c --head 81ea4f554629f0df4e6f8f533f357f4f54481cdf --patch 81ea4f554629f0df4e6f8f533f357f4f54481cdf...1bd824d4af7c8f99002473991c03ccb810e38513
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
- `blazesym-c`

### `aarch64-linux`

❌ → ✅ · 1 package
- `blazesym-c`

### `aarch64-darwin`

No changes.
