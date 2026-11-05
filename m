From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.stdlib: disable LTO on aarch64-linux
Date: Thu, 05 Nov 2026 03:06:01 +0000
Message-ID: <583385.c6648563500@nixpkgs.nixlore.dev>
In-Reply-To: <583385@nixpkgs.nixlore.dev>
References: <583385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583385#issuecomment-6648563500
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · b0cafddb6da84ccdbe4debc8f2779c287bcff9a8 → 4c37b35ecd85b6a6ecfbfbba1c29d78b6120ada5
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base b0cafddb6da84ccdbe4debc8f2779c287bcff9a8 --head b0cafddb6da84ccdbe4debc8f2779c287bcff9a8 --patch b0cafddb6da84ccdbe4debc8f2779c287bcff9a8...4c37b35ecd85b6a6ecfbfbba1c29d78b6120ada5
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

✅ → ✅ · 3 packages
- `swiftPackages.stdlib`
- `swiftPackages.swift-syntax`
- `swiftPackages.swiftc`

🚫 → ✅ · 48 packages (37 unique)
- `age-plugin-se`
- `cgtcalc`
- `mask`
- `open-apple-macros`
- `protoc-gen-swift`
- `sourcekit-lsp` = `swiftPackages.sourcekit-lsp`
- `swift-format` = `swiftPackages.swift-format`
- `swift.tests.cxx-interop-lld` = `swiftPackages.swift.tests.cxx-interop-lld`
- `swift.tests.cxx-interop` = `swiftPackages.swift.tests.cxx-interop`
- `swift.tests.differentiation` = `swiftPackages.swift.tests.differentiation`
- `swift.tests.foundation-macros` = `swiftPackages.swift.tests.foundation-macros`
- `swift.tests.repl` = `swiftPackages.swift.tests.repl`
- `swift.tests.scripting` = `swiftPackages.swift.tests.scripting`
- `swift.tests.swift-testing` = `swiftPackages.swift.tests.swift-testing`
- `swiftPackages.indexstore-db`
- `swiftPackages.swift-argument-parser`
- `swiftPackages.swift-asn1`
- `swiftPackages.swift-build`
- `swiftPackages.swift-certificates`
- `swiftPackages.swift-corelibs-foundation`
- `swiftPackages.swift-corelibs-xctest`
- `swiftPackages.swift-crypto`
- `swiftPackages.swift-docc`
- `swiftPackages.swift-driver.tests.not-in-toolchain`
- `swiftPackages.swift-driver.tests.swift-not-on-path`
- `swiftPackages.swift-driver`
- `swiftPackages.swift-llbuild`
- `swiftPackages.swift-system`
- `swiftPackages.swift-testing`
- `swiftPackages.swift-tools-protocols`
- `swiftPackages.swift-tools-support-core`
- `swiftPackages.swiftly`
- `swift` = `swiftPackages.swift`
- `swiftformat.tests.format`
- `swiftformat`
- `swiftpm` = `swiftPackages.swiftpm`
- `unxip`

❌ → ✅ · 4 packages (3 unique)
- `swift-corelibs-libdispatch` = `swiftPackages.swift-corelibs-libdispatch`
- `swiftPackages.swift-collections`
- `swiftPackages.swift-foundation`

### `aarch64-darwin`

No changes.
