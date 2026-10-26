From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: 2.8 -> 2.8.1
Date: Mon, 26 Oct 2026 12:33:18 +0000
Message-ID: <578579.c6416092136@nixpkgs.nixlore.dev>
In-Reply-To: <578579@nixpkgs.nixlore.dev>
References: <578579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578579#issuecomment-6416092136
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · ce239333e15d861fb69c48669276a50cb0bd919d → 05ea442b161de8e58b74c92ed7ac7bd7fe41fd30

Expand this for a reproducible command.
```sh
npb --base ce239333e15d861fb69c48669276a50cb0bd919d --head 05ea442b161de8e58b74c92ed7ac7bd7fe41fd30 -p stdenv -p gnupatch -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
