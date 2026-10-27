From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use llvmPackages_23
Date: Tue, 27 Oct 2026 21:05:54 +0000
Message-ID: <578990.c6453550892@nixpkgs.nixlore.dev>
In-Reply-To: <578990@nixpkgs.nixlore.dev>
References: <578990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578990#issuecomment-6453550892
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 00c30e69273f1242704d2da56dea6b77eda45d69 → aa0cf492b8fbf63b2bfb5ad0fbe070c5a85ba1fb

Expand this for a reproducible command.
```sh
npb --base 00c30e69273f1242704d2da56dea6b77eda45d69 --head aa0cf492b8fbf63b2bfb5ad0fbe070c5a85ba1fb -p stdenv -p cargo-binstall -p firefox -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

✅ → ✅ · 5 packages
- `cargo-binstall`
- `firefox`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.succeedOnFailure`
- `stdenv`
