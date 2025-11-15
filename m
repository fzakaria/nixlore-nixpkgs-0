From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix build with Clang 21 by adding missing type_traits include
Date: Sat, 15 Nov 2025 02:25:43 +0000
Message-ID: <461790.c3535425329@nixpkgs.nixlore.dev>
In-Reply-To: <461790@nixpkgs.nixlore.dev>
References: <461790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461790#issuecomment-3535425329
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461790`
Commit: `86707de1220d0d31a4978fa5d62d6cf94936b8ac`

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- age-plugin-se
- deadbeef
- deadbeef-with-plugins
- deadbeefPlugins.headerbar-gtk3
- deadbeefPlugins.lyricbar
- deadbeefPlugins.mpris2
- deadbeefPlugins.musical-spectrum
- deadbeefPlugins.playlist-manager
- deadbeefPlugins.statusnotifier
- deadbeefPlugins.waveform-seekbar
- ghidra-extensions.ghidraninja-ghidra-scripts
- protoc-gen-swift
- sentry-cli
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- swiftPackages.Dispatch (swift-corelibs-libdispatch)
- swiftPackages.Dispatch.dev (swift-corelibs-libdispatch.dev)
- swiftPackages.Dispatch.man (swift-corelibs-libdispatch.man)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
- swiftPackages.Foundation
- swiftPackages.Foundation.dev
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)
- swiftformat

---

Error logs: `x86_64-linux`

swiftPackages.swift-unwrapped
<pre>patching file lib/ClangImporter/ClangIncludePaths.cpp
patching file lib/Driver/ToolChains.cpp
Hunk #1 succeeded at 1529 (offset 40 lines).
patching file cmake/modules/SwiftConfigureSDK.cmake
Hunk #1 succeeded at 217 (offset 28 lines).
patching file lib/Driver/ToolChains.cpp
Hunk #1 succeeded at 1506 (offset 51 lines).
patching file lib/Frontend/CompilerInvocation.cpp
Hunk #1 succeeded at 223 (offset 38 lines).
Hunk #2 succeeded at 240 (offset 38 lines).
patching file lib/Frontend/CompilerInvocation.cpp
Hunk #1 succeeded at 62 (offset 13 lines).
patching file lib/Support/Unix/Path.inc
Hunk #1 succeeded at 1431 (offset 51 lines).
Hunk #2 succeeded at 1455 (offset 51 lines).
patching file include/llvm/Support/type_traits.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file include/llvm/Support/type_traits.h.rej</pre>
