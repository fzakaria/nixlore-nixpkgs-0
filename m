From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.drbd: 9.3.2 -> 9.3.3
Date: Fri, 04 Sep 2026 20:14:47 +0000
Message-ID: <504903.c5545950106@nixpkgs.nixlore.dev>
In-Reply-To: <504903@nixpkgs.nixlore.dev>
References: <504903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504903#issuecomment-5545950106
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · fe4f103a609b4e9144cacacdce97c6bc5045f67c → 8c0c0b966ab8f8119f3ee7d27274ba7fe6855033

Expand this for a reproducible command.
```sh
npb --base fe4f103a609b4e9144cacacdce97c6bc5045f67c --head d202d8e93b5b99007c8fe109c5e877a582958517 --patch d202d8e93b5b99007c8fe109c5e877a582958517...8c0c0b966ab8f8119f3ee7d27274ba7fe6855033 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 14 packages (9 unique)
- `linuxKernel.packages.linux_5_10.drbd`
- `linuxKernel.packages.linux_5_15.drbd`
- `linuxKernel.packages.linux_6_1.drbd`
- `linuxKernel.packages.linux_6_12.drbd`
- `linuxKernel.packages.linux_6_6.drbd`
- `linuxKernel.packages.linux_7_1.drbd`
- `linuxPackages_latest.drbd` = `linuxKernel.packages.linux_7_2.drbd`
- `linuxPackages_xanmod_latest.drbd` = `linuxPackages_xanmod_stable.drbd` = `linuxKernel.packages.linux_xanmod_latest.drbd` = `linuxKernel.packages.linux_xanmod_stable.drbd`
- `linuxPackages_zen.drbd` = `linuxKernel.packages.linux_zen.drbd`

### `aarch64-linux`

✅ → ✅ · 8 packages (7 unique)
- `linuxKernel.packages.linux_5_10.drbd`
- `linuxKernel.packages.linux_5_15.drbd`
- `linuxKernel.packages.linux_6_1.drbd`
- `linuxKernel.packages.linux_6_12.drbd`
- `linuxKernel.packages.linux_6_6.drbd`
- `linuxKernel.packages.linux_7_1.drbd`
- `linuxPackages_latest.drbd` = `linuxKernel.packages.linux_7_2.drbd`

### `aarch64-darwin`

No changes.
