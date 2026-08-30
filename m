From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.tpm2-pytss: 3.0.0rc1 -> 3.0.0
Date: Sun, 30 Aug 2026 02:43:25 +0000
Message-ID: <557304.c5466297472@nixpkgs.nixlore.dev>
In-Reply-To: <557304@nixpkgs.nixlore.dev>
References: <557304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557304#issuecomment-5466297472
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · f82a587d19a7ca885247ec81e813d6e334bba660 → 99673f2f71d61b871f349dcdd56fd75bcb4129d3

Expand this for a reproducible command.
```sh
npb --base f82a587d19a7ca885247ec81e813d6e334bba660 --head 119f839f776558fed9dc9b285eed26246e03e32f --patch 119f839f776558fed9dc9b285eed26246e03e32f...99673f2f71d61b871f349dcdd56fd75bcb4129d3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 26 packages (8 unique)
- `python313Packages.tpm2-pytss`
- `python314Packages.tpm2-pytss`
- `tpm2-pkcs11-abrmd` = `tpm2-pkcs11.tests.abrmd` = `tpm2-pkcs11-fapi.tests.abrmd` = `tpm2-pkcs11-abrmd.tests.abrmd` = `tpm2-pkcs11-esapi.tests.abrmd`
- `tpm2-pkcs11-esapi` = `tpm2-pkcs11.tests.esapi` = `tpm2-pkcs11-fapi.tests.esapi` = `tpm2-pkcs11-abrmd.tests.esapi` = `tpm2-pkcs11-esapi.tests.esapi`
- `tpm2-pkcs11-fapi` = `tpm2-pkcs11.tests.fapi` = `tpm2-pkcs11-fapi.tests.fapi` = `tpm2-pkcs11-abrmd.tests.fapi` = `tpm2-pkcs11-esapi.tests.fapi`
- `tpm2-pkcs11.tests.esapi-abrmd` = `tpm2-pkcs11-fapi.tests.esapi-abrmd` = `tpm2-pkcs11-abrmd.tests.esapi-abrmd` = `tpm2-pkcs11-esapi.tests.esapi-abrmd`
- `tpm2-pkcs11.tests.fapi-abrmd` = `tpm2-pkcs11-fapi.tests.fapi-abrmd` = `tpm2-pkcs11-abrmd.tests.fapi-abrmd` = `tpm2-pkcs11-esapi.tests.fapi-abrmd`
- `tpm2-pkcs11`

### `aarch64-linux`

✅ → ✅ · 26 packages (8 unique)
- `python313Packages.tpm2-pytss`
- `python314Packages.tpm2-pytss`
- `tpm2-pkcs11-abrmd` = `tpm2-pkcs11.tests.abrmd` = `tpm2-pkcs11-fapi.tests.abrmd` = `tpm2-pkcs11-abrmd.tests.abrmd` = `tpm2-pkcs11-esapi.tests.abrmd`
- `tpm2-pkcs11-esapi` = `tpm2-pkcs11.tests.esapi` = `tpm2-pkcs11-fapi.tests.esapi` = `tpm2-pkcs11-abrmd.tests.esapi` = `tpm2-pkcs11-esapi.tests.esapi`
- `tpm2-pkcs11-fapi` = `tpm2-pkcs11.tests.fapi` = `tpm2-pkcs11-fapi.tests.fapi` = `tpm2-pkcs11-abrmd.tests.fapi` = `tpm2-pkcs11-esapi.tests.fapi`
- `tpm2-pkcs11.tests.esapi-abrmd` = `tpm2-pkcs11-fapi.tests.esapi-abrmd` = `tpm2-pkcs11-abrmd.tests.esapi-abrmd` = `tpm2-pkcs11-esapi.tests.esapi-abrmd`
- `tpm2-pkcs11.tests.fapi-abrmd` = `tpm2-pkcs11-fapi.tests.fapi-abrmd` = `tpm2-pkcs11-abrmd.tests.fapi-abrmd` = `tpm2-pkcs11-esapi.tests.fapi-abrmd`
- `tpm2-pkcs11`

### `aarch64-darwin`

No changes.

### `x86_64-darwin`

No changes.
