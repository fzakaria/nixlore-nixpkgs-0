From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.libtorch-ffi: skip the libtorch download explicitly
Date: Mon, 07 Dec 2026 21:09:30 +0000
Message-ID: <598927.c7496205026@nixpkgs.nixlore.dev>
In-Reply-To: <598927@nixpkgs.nixlore.dev>
References: <598927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598927#issuecomment-7496205026
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598927`
Commit: `d64e81dbdd170665a5dcf9447ffc4cefa4c08ff4`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- haskellPackages.dataframe-hasktorch
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.hasktorch
- haskellPackages.ihaskell-dataframe

  ✅ 1 package built:

- haskellPackages.libtorch-ffi

The four failures are not built at all: hasktorch depends on finite-typelits through vector-sized, which fails on haskell-updates (`Duplicate instance declarations: instance Arbitrary Natural`), fixed by #598796; the others depend on hasktorch.
