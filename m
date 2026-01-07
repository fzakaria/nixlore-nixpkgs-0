From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2025.09.2+418 -> 2026.01.0+392
Date: Wed, 07 Jan 2026 07:35:28 +0000
Message-ID: <477606.c3717667132@nixpkgs.nixlore.dev>
In-Reply-To: <477606@nixpkgs.nixlore.dev>
References: <477606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477606#issuecomment-3717667132
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following on aarch64-darwin:

```
error: Cannot build '/nix/store/xc1i6kgpgr81vzgy9vdn3hqj2wsf4b47-RStudio-2026.01.0+392.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ldlmsdm4mac84y9dqhf8iib32ma39qqz-RStudio-2026.01.0+392
       Last 25 log lines:
       > [ 48%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsErrorCategory.cpp.o
       > [ 48%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/system/Win32PtyTests.cpp.o
       > [ 48%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsPlot.cpp.o
       > [ 48%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsPlotManipulator.cpp.o
       > [ 50%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsPlotManipulatorManager.cpp.o
       > [ 50%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/system/Win32SystemTests.cpp.o
       > [ 50%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsPlotManager.cpp.o
       > [ 50%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/system/XdgTests.cpp.o
       > [ 50%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/system/encryption/EncryptionTests.cpp.o
       > [ 51%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/terminal/PrivateCommandTests.cpp.o
       > [ 51%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/text/AnsiCodeParserTests.cpp.o
       > [ 51%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsUtils.cpp.o
       > [ 51%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsDevDesc.cpp.o
       > [ 51%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RGraphicsHandler.cpp.o
       > [ 51%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/graphics/RShadowPngGraphicsHandler.cpp.o
       > [ 51%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/text/DcfParserTests.cpp.o
       > [ 51%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/session/REmbeddedPosix.cpp.o
       > [ 51%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/text/TermBufferParserTests.cpp.o
       > [ 51%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/text/TextCursorTests.cpp.o
       > [ 51%] Linking CXX executable rstudio-core-tests
       > ld: warning: directory not found for option '-L/nix/var/nix/builds/nix-782-1800531510/source/HOMEBREW_PREFIX-NOTFOUND/opt/icu4c/lib'
       > [ 51%] Built target rstudio-core-tests
       > [ 52%] Linking CXX static library librstudio-r.a
       > [ 52%] Built target rstudio-r
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/xc1i6kgpgr81vzgy9vdn3hqj2wsf4b47-RStudio-2026.01.0+392.drv
```
