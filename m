From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: 2.8 -> 2.8.1
Date: Mon, 26 Oct 2026 14:22:42 +0000
Message-ID: <578579.c6418407997@nixpkgs.nixlore.dev>
In-Reply-To: <578579@nixpkgs.nixlore.dev>
References: <578579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578579#issuecomment-6418407997
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 93f41d5bd7dfb5561ad06146f37015eef394ff58 → c0d41caac2f1164efbc8a0b75297e5e93f47aadf

Expand this for a reproducible command.
```sh
npb --base 93f41d5bd7dfb5561ad06146f37015eef394ff58 --head c0d41caac2f1164efbc8a0b75297e5e93f47aadf -p stdenv -p gnupatch -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `gnupatch`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `gnupatch`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`

### `aarch64-darwin`

✅ → ✅ · 4 packages
- `gnupatch`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`
