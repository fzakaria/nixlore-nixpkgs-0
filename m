From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] file: add self as co-maintainer, add test, use versionCheckHook
Date: Sun, 20 Sep 2026 02:08:32 +0000
Message-ID: <565106.c5746936372@nixpkgs.nixlore.dev>
In-Reply-To: <565106@nixpkgs.nixlore.dev>
References: <565106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565106#issuecomment-5746936372
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 4d1bee9f38a507d30108d59441b1e16df6d25ed5 → 87682609105546403640e20635bf39dd92d5e24b

Expand this for a reproducible command.
```sh
npb --base 4d1bee9f38a507d30108d59441b1e16df6d25ed5 --head 87682609105546403640e20635bf39dd92d5e24b -p file -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `file.tests.pkg-config`
- `file`

➖ → ✅ · 1 package
- `file.tests.musl`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `file.tests.pkg-config`
- `file`

➖ → ✅ · 1 package
- `file.tests.musl`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `file.tests.pkg-config`
- `file`
