From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: improve `postInstallSaveChecksumPhase`
Date: Wed, 28 Oct 2026 21:17:27 +0000
Message-ID: <579836.c6480908412@nixpkgs.nixlore.dev>
In-Reply-To: <579836@nixpkgs.nixlore.dev>
References: <579836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579836#issuecomment-6480908412
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · c1db351638341950e4e6af2e381d798255f4d65c → 96ee5b504d90415cef0e2eda077940936bf25f74

Expand this for a reproducible command.
```sh
npb --base c1db351638341950e4e6af2e381d798255f4d65c --head 96ee5b504d90415cef0e2eda077940936bf25f74 -p stdenv -p gcc13Stdenv -p gcc14Stdenv -p gcc15Stdenv -p gcc16Stdenv -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 15 packages
- `gcc13Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc13Stdenv.tests.succeedOnFailure`
- `gcc13Stdenv`
- `gcc14Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc14Stdenv.tests.succeedOnFailure`
- `gcc14Stdenv`
- `gcc15Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc15Stdenv.tests.succeedOnFailure`
- `gcc15Stdenv`
- `gcc16Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc16Stdenv.tests.succeedOnFailure`
- `gcc16Stdenv`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`

### `aarch64-linux`

✅ → ✅ · 15 packages
- `gcc13Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc13Stdenv.tests.succeedOnFailure`
- `gcc13Stdenv`
- `gcc14Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc14Stdenv.tests.succeedOnFailure`
- `gcc14Stdenv`
- `gcc15Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc15Stdenv.tests.succeedOnFailure`
- `gcc15Stdenv`
- `gcc16Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc16Stdenv.tests.succeedOnFailure`
- `gcc16Stdenv`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`

### `aarch64-darwin`

✅ → ✅ · 15 packages
- `gcc13Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc13Stdenv.tests.succeedOnFailure`
- `gcc13Stdenv`
- `gcc14Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc14Stdenv.tests.succeedOnFailure`
- `gcc14Stdenv`
- `gcc15Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc15Stdenv.tests.succeedOnFailure`
- `gcc15Stdenv`
- `gcc16Stdenv.tests.inputDerivationRequiredSystemFeatures`
- `gcc16Stdenv.tests.succeedOnFailure`
- `gcc16Stdenv`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`
