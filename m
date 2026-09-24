From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cuda_compat: return `null` on unsupported platforms, ignore `libcrypto` shared objects
Date: Thu, 24 Sep 2026 14:02:49 +0000
Message-ID: <566290.c5815613902@nixpkgs.nixlore.dev>
In-Reply-To: <566290@nixpkgs.nixlore.dev>
References: <566290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566290#issuecomment-5815613902
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566290 --extra-nixpkgs-config '{ cudaCapabilities = [ "12.1" ]; cudaSupport = true; allowBroken = true; allowUnfree = true; }' --tests`
Commit: `4692c021a8a6602792d762f33a19a68923f6c74e`

---
### `aarch64-linux`

  ✅ 6 packages built:

- tests.pkg-config.defaultPkgConfigPackages.ompi-f77
- tests.pkg-config.defaultPkgConfigPackages.ompi-f90
- tests.pkg-config.defaultPkgConfigPackages.ompi-cxx
- tests.pkg-config.defaultPkgConfigPackages.ompi
- tests.pkg-config.defaultPkgConfigPackages.ompi-c
- tests.pkg-config.defaultPkgConfigPackages.ompi-fort
