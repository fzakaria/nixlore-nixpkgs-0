From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] xeus-cpp: init at 0.10.0
Date: Wed, 02 Sep 2026 12:12:02 +0000
Message-ID: <558639.c5509319689@nixpkgs.nixlore.dev>
In-Reply-To: <558639@nixpkgs.nixlore.dev>
References: <558639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558639#issuecomment-5509319689
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cpp-interop` fails on Darwin on `master` too, and nothing's wrong with the backport (it doesn't break anything that already exists). It can be fixed on master and backported.

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9 → 8ed8cdeb3c4480092dbb1aa58c3acf0e80c91a68

Expand this for a reproducible command.
```sh
npb --base 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9 --head 91c78d5983636e0b15418fe1d92549de051e81f1 --patch 91c78d5983636e0b15418fe1d92549de051e81f1...8ed8cdeb3c4480092dbb1aa58c3acf0e80c91a68 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `cpp-interop`
- `xeus-cpp`

### `aarch64-linux`

➖ → ✅ · 2 packages
- `cpp-interop`
- `xeus-cpp`

### `aarch64-darwin`

➖ → ❌ · 1 package
- `cpp-interop`

➖ → ❔ · 1 package
- `xeus-cpp`

### `x86_64-darwin`

➖ → ❌ · 1 package
- `cpp-interop`

➖ → ❔ · 1 package
- `xeus-cpp`
