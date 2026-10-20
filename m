From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: enable strictDeps, __structuredAttrs
Date: Tue, 20 Oct 2026 10:52:11 +0000
Message-ID: <575697.c6289233817@nixpkgs.nixlore.dev>
In-Reply-To: <575697@nixpkgs.nixlore.dev>
References: <575697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575697#issuecomment-6289233817
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · be298b20eebafb6a3d285243b095b6eeea6dc3fb → 9aced67273bbf9797a6bd90561f794dceac13a09

Expand this for a reproducible command.
```sh
npb --base be298b20eebafb6a3d285243b095b6eeea6dc3fb --head 9aced67273bbf9797a6bd90561f794dceac13a09 -p libsodium -p python3Packages.pynacl -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`
