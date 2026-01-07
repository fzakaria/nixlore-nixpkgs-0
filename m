From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix build with gcc15
Date: Wed, 07 Jan 2026 18:05:32 +0000
Message-ID: <468796.c3720098546@nixpkgs.nixlore.dev>
In-Reply-To: <468796@nixpkgs.nixlore.dev>
References: <468796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468796#issuecomment-3720098546
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468796`
Commit: [`649c69d226d274e861b21ea5777071e9c2483b5a`](https://github.com/NixOS/nixpkgs/commit/649c69d226d274e861b21ea5777071e9c2483b5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/649c69d226d274e861b21ea5777071e9c2483b5a..pull/468796/head))
Merge: [`3666171717f851bf35921c0846f3b2d0ffefdb49`](https://github.com/NixOS/nixpkgs/commit/3666171717f851bf35921c0846f3b2d0ffefdb49)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20786992041

---
### `x86_64-linux`

  :x: 32 packages failed to build:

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
- protoc-gen-swift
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
<pre>                                   ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:368:18: note: in instantiation of template class &#x27;llvm::hashing::detail::is_hashable_data&lt;const void *&gt;&#x27; requested here
std::enable_if_t&lt;is_hashable_data&lt;T&gt;::value, T&gt;
                 ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:560:63: note: while substituting deduced template arguments into function template &#x27;get_hashable_data&#x27; [with T = const void *]
    buffer_ptr = combine_data(length, buffer_ptr, buffer_end, get_hashable_data(arg));
                                                              ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:608:17: note: in instantiation of function template specialization &#x27;llvm::hashing::detail::hash_combine_recursive_helper::combine&lt;const void *, const void *&gt;&#x27; requested here
  return helper.combine(0, helper.buffer, helper.buffer + 64, args...);
                ^
/build/src/swift/include/swift/Basic/SourceLoc.h:291:12: note: in instantiation of function template specialization &#x27;llvm::hash_combine&lt;const void *, const void *&gt;&#x27; requested here
    return hash_combine(Val.Start.getOpaquePointerValue(),
           ^
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/type_traits:654:12: note: definition here is not reachable
    struct is_class
           ^
/build/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift:13:8: error: could not build C module &#x27;BasicBridging&#x27;
import BasicBridging
       ^
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 23 packages failed to build:

- age-plugin-se
- protoc-gen-swift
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

Error logs: `aarch64-linux`

swiftPackages.swift-unwrapped
<pre>                                   ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:368:18: note: in instantiation of template class &#x27;llvm::hashing::detail::is_hashable_data&lt;const void *&gt;&#x27; requested here
std::enable_if_t&lt;is_hashable_data&lt;T&gt;::value, T&gt;
                 ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:560:63: note: while substituting deduced template arguments into function template &#x27;get_hashable_data&#x27; [with T = const void *]
    buffer_ptr = combine_data(length, buffer_ptr, buffer_end, get_hashable_data(arg));
                                                              ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:608:17: note: in instantiation of function template specialization &#x27;llvm::hashing::detail::hash_combine_recursive_helper::combine&lt;const void *, const void *&gt;&#x27; requested here
  return helper.combine(0, helper.buffer, helper.buffer + 64, args...);
                ^
/build/src/swift/include/swift/Basic/SourceLoc.h:291:12: note: in instantiation of function template specialization &#x27;llvm::hash_combine&lt;const void *, const void *&gt;&#x27; requested here
    return hash_combine(Val.Start.getOpaquePointerValue(),
           ^
/nix/store/sbfrl6127w424l34lsq0lzryibq1226j-gcc-15.2.0/include/c++/15.2.0/type_traits:654:12: note: definition here is not reachable
    struct is_class
           ^
/build/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift:13:8: error: could not build C module &#x27;BasicBridging&#x27;
import BasicBridging
       ^
ninja: build stopped: subcommand failed.</pre>
