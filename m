From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.15.2 -> 0.19.2
Date: Wed, 07 Oct 2026 22:02:35 +0000
Message-ID: <569010.c6047737351@nixpkgs.nixlore.dev>
In-Reply-To: <569010@nixpkgs.nixlore.dev>
References: <569010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569010#issuecomment-6047737351
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 97fb57559c8b3c326f6d514fec112e6e7f9abd82 → dcd39b08ff0d6319b0cdc69dbab3df2d32213cc0

Expand this for a reproducible command.
```sh
npb --base 97fb57559c8b3c326f6d514fec112e6e7f9abd82 --head dcd39b08ff0d6319b0cdc69dbab3df2d32213cc0 -p stdenv -p pkgsMusl.stdenv -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages
- `pkgsMusl.stdenv.tests.inputDerivationRequiredSystemFeatures`
- `pkgsMusl.stdenv.tests.succeedOnFailure`
- `pkgsMusl.stdenv`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`

### `aarch64-linux`

✅ → ✅ · 6 packages
- `pkgsMusl.stdenv.tests.inputDerivationRequiredSystemFeatures`
- `pkgsMusl.stdenv.tests.succeedOnFailure`
- `pkgsMusl.stdenv`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`
