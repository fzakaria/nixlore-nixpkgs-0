From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Fri, 04 Sep 2026 20:45:23 +0000
Message-ID: <536693.c5546249426@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693#issuecomment-5546249426
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · b35ad39a6a1c37704da808c7e14df7c113c872f5 → c8d6e7790c69ead4c296e4d4ec7b79f027281fb7

Expand this for a reproducible command.
```sh
npb --base b35ad39a6a1c37704da808c7e14df7c113c872f5 --head 306a96f67561498cb8b7f89be1a067396cacd992 --patch 306a96f67561498cb8b7f89be1a067396cacd992...c8d6e7790c69ead4c296e4d4ec7b79f027281fb7 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `libdjinterop`
- `mixxx`

➖ → ✅ · 2 packages
- `libdjinterop.tests.cmake-config`
- `libdjinterop.tests.pkg-config`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `libdjinterop`
- `mixxx`

➖ → ✅ · 2 packages
- `libdjinterop.tests.cmake-config`
- `libdjinterop.tests.pkg-config`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `libdjinterop.tests.cmake-config`
- `libdjinterop.tests.pkg-config`

❌ → ✅ · 1 package
- `libdjinterop`
