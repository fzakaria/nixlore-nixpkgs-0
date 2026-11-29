From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rust_1_100: 1.100.0 -> 1.100.1
Date: Sun, 29 Nov 2026 00:01:29 +0000
Message-ID: <594599.c7247819878@nixpkgs.nixlore.dev>
In-Reply-To: <594599@nixpkgs.nixlore.dev>
References: <594599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594599#issuecomment-7247819878
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · b9888df5728b266fb82d1d25b13f2630c91d3936 → aca851002a350d5f425c167a41d335341249680f
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base b9888df5728b266fb82d1d25b13f2630c91d3936 --head b9888df5728b266fb82d1d25b13f2630c91d3936 --patch b9888df5728b266fb82d1d25b13f2630c91d3936...acf
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 13 packages (11 unique)
- `cargo-binstall`
- `kanidmWithSecretProvisioning_1_11.tests.kanidm`
- `kanidmWithSecretProvisioning_1_11`
- `kanidmWithSecretProvisioning_1_12.tests.kanidm`
- `kanidmWithSecretProvisioning_1_12`
- `kanidm_1_11.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_11.tests.kanidm-provisioning`
- `kanidm_1_11.tests.kanidm`
- `kanidm_1_11`
- `kanidm_1_12.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_12.tests.kanidm-provisioning`
- `kanidm_1_12.tests.kanidm`
- `kanidm_1_12`

### `aarch64-darwin`

✅ → ✅ · 5 packages
- `cargo-binstall`
- `kanidmWithSecretProvisioning_1_11`
- `kanidmWithSecretProvisioning_1_12`
- `kanidm_1_11`
- `kanidm_1_12`

❔ → ❔ · 8 packages (6 unique)
- `kanidmWithSecretProvisioning_1_11.tests.kanidm`
- `kanidmWithSecretProvisioning_1_12.tests.kanidm`
- `kanidm_1_11.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_11.tests.kanidm-provisioning`
- `kanidm_1_11.tests.kanidm`
- `kanidm_1_12.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_12.tests.kanidm-provisioning`
- `kanidm_1_12.tests.kanidm`

### `x86_64-linux`

❌ → ❌ · 4 packages
- `kanidmWithSecretProvisioning_1_11.tests.kanidm`
- `kanidmWithSecretProvisioning_1_12.tests.kanidm`
- `kanidm_1_11.tests.kanidm`
- `kanidm_1_12.tests.kanidm`

✅ → ✅ · 9 packages (7 unique)
- `cargo-binstall`
- `kanidmWithSecretProvisioning_1_11`
- `kanidmWithSecretProvisioning_1_12`
- `kanidm_1_11.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_11.tests.kanidm-provisioning`
- `kanidm_1_11`
- `kanidm_1_12.tests.kanidm-provisioning` = `kanidmWithSecretProvisioning_1_12.tests.kanidm-provisioning`
- `kanidm_1_12`
