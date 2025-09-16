From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 16 Sep 2025 19:39:07 +0000
Message-ID: <440410.c3300102816@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3300102816
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased and will rebuild GHC 9.10.3 now, to then look into that kind of verification.

I did the same steps of verification, here's the result:
```
% diff -r before after
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Dwarf.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm/Wasm/Asm.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/CmmToAsm.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Driver/Session.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Binary.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Iface/Ext/Types.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Config.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/Constants.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Settings/IO.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Unit/Types.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.dyn_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.dyn_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/GHC/Utils/Panic/Plain.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/libHSghc-9.10.3-9268.a and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/libHSghc-9.10.3-9268.a differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/libHSghc-9.10.3-9268_p.a and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/ghc-9.10.3-9268/libHSghc-9.10.3-9268_p.a differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/libHSghc-9.10.3-9268-ghc9.10.3.dylib and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/libHSghc-9.10.3-9268-ghc9.10.3.dylib differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/xhtml-3000.2.2.1-6de8/Text/XHtml/Transitional.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/xhtml-3000.2.2.1-6de8/Text/XHtml/Transitional.p_hi differ
Binary files before/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/xhtml-3000.2.2.1-6de8/Text/XHtml.p_hi and after/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3/xhtml-3000.2.2.1-6de8/Text/XHtml.p_hi differ
diff -r before/lib/ghc-9.10.3/lib/package.conf.d/ghc-9.10.3-9268.conf after/lib/ghc-9.10.3/lib/package.conf.d/ghc-9.10.3-9268.conf
28c28
< abi:                  f5ba5386991c4af6898d550c95dbdb70
---
> abi:                  48b0eff5c38647c160ef0ead79aa5022
diff -r before/lib/ghc-9.10.3/lib/package.conf.d/ghc-9.10.3-9268.conf.copy after/lib/ghc-9.10.3/lib/package.conf.d/ghc-9.10.3-9268.conf.copy
28c28
< abi:                  f5ba5386991c4af6898d550c95dbdb70
---
> abi:                  48b0eff5c38647c160ef0ead79aa5022
Binary files before/lib/ghc-9.10.3/lib/package.conf.d/package.cache and after/lib/ghc-9.10.3/lib/package.conf.d/package.cache differ
```
