From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix darwin build
Date: Fri, 30 Jan 2026 06:47:09 +0000
Message-ID: <485174.c3822144203@nixpkgs.nixlore.dev>
In-Reply-To: <485174@nixpkgs.nixlore.dev>
References: <485174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485174#issuecomment-3822144203
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485174`
Commit: `1be55dd35151a8c3e6a35ddb81df684d842fe0c2`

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
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.pythonnet
- python314Packages.pythonnet.dist

  :x: 21 packages failed to build:

- boogie (dotnetPackages.Boogie)
- dafny
- discordchatexporter-cli
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_6.godot-mono.man, godot_4-mono.man, godot_4_6-mono.man)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_5-mono.man (godotPackages_4_5.godot-mono.man)
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- libation
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist
- radarr
- switchfin
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env

  :white_check_mark: 263 packages built:

- ArchiSteamFarm
- age-plugin-se
- airdrop-cli
- ani-cli
- anki
- anki.doc
- anki.lib
- anki.man
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- autokbisw
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bilibili-tui
- binary-object-scanner
- blendfarm
- bms-to-osu
- btcpayserver
- btcpayserver-altcoins
- changedetection-io
- changedetection-io.dist
- ciderpress2
- clps2c-compiler
- cplay-ng
- cplay-ng.dist
- csharpier
- csharprepl
- curseradio
- curseradio.dist
- cyclonedx-cli
- dark-mode-notify
- dependency-track
- depotdownloader
- desktoppr
- dmlive
- docfx
- dockutil
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dra-cla
- duplicati
- ersatztv
- famistudio
- fantomas
- feishin
- ff2mpv
- ff2mpv-go
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gonic
- gophertube
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- ilspycmd
- imewlconverter
- immichframe
- invidtui
- jackett
- jellyfin
- jellyfin-desktop
- jellyfin-tui
- jellytui
- juniper
- ki
- ki.dist
- knossosnet
- liborbispkg-pkgtool
- lidarr
- luarenamer
- lubelogger
- macism
- marksman
- mesen
- mnemosyne
- mnemosyne.dist
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- needle
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- openwith
- ostui
- pam-watchid
- patchcil
- pipe-viewer
- pipe-viewer.devdoc
- pre-commit
- pre-commit.dist
- previewqt
- protoc-gen-swift
- prowlarr
- ps2patchelf
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- radio-cli
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- sentry-cli
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- smtp4dev
- somafm-cli
- sonarr
- sourcegit
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- spotlight-downloader
- steam-lancache-prefill
- subtitleedit
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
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
- termusic
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tomato-c
- tone
- torrentstream
- tt-smi
- tt-smi.dist
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- ytfzf
- ytui-music

---

Error logs: `x86_64-linux`

swiftPackages.swift-unwrapped
<pre>/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:183:26: error: no member named &#x27;size&#x27; in &#x27;SmallVectorTemplateCommon&lt;T, type-parameter-0-1&gt;&#x27;
  183 |     if (NewSize &lt;= this-&gt;size())
      |                    ~~~~  ^
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:187:29: error: no member named &#x27;capacity&#x27; in &#x27;SmallVectorTemplateCommon&lt;T, type-parameter-0-1&gt;&#x27;
  187 |     return NewSize &lt;= this-&gt;capacity();
      |                       ~~~~  ^
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:200:55: error: no member named &#x27;size&#x27; in &#x27;SmallVectorTemplateCommon&lt;T, type-parameter-0-1&gt;&#x27;
  200 |     this-&gt;assertSafeToReferenceAfterResize(Elt, this-&gt;size() + N);
      |                                                 ~~~~  ^
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:270:45: error: no member named &#x27;BeginX&#x27; in &#x27;SmallVectorTemplateCommon&lt;T, type-parameter-0-1&gt;&#x27;
  270 |   iterator begin() { return (iterator)this-&gt;BeginX; }
      |                                       ~~~~  ^
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:271:63: error: no member named &#x27;BeginX&#x27; in &#x27;SmallVectorTemplateCommon&lt;T, type-parameter-0-1&gt;&#x27;
  271 |   const_iterator begin() const { return (const_iterator)this-&gt;BeginX; }
      |                                                         ~~~~  ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
[11/3307] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/circular_raw_ostream.cpp.o
FAILED: lib/Support/CMakeFiles/LLVMSupport.dir/circular_raw_ostream.cpp.o
/nix/store/6n5r46icm0bl55s9p5z2zgcv93m39r5l-clang-wrapper-21.1.8/bin/clang++ -DGTEST_HAS_RTTI=0 -D_GNU_SOURCE -D__STDC</pre>

---

Error logs: `aarch64-linux`

swiftPackages.swift-unwrapped
<pre>[11/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/ARMBuildAttrs.cpp.o
[12/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APSInt.cpp.o
[13/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BuryPointer.cpp.o
[14/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BlockFrequency.cpp.o
[15/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BinaryStreamError.cpp.o
[16/3313] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/MicrosoftDemangle.cpp.o
[17/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AArch64TargetParser.cpp.o
[18/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/ARMTargetParser.cpp.o
[19/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APFixedPoint.cpp.o
[20/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BranchProbability.cpp.o
[21/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BinaryStreamReader.cpp.o
[22/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BinaryStreamRef.cpp.o
[23/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/ARMAttributeParser.cpp.o
[24/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/BinaryStreamWriter.cpp.o
[25/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AMDGPUMetadata.cpp.o
[26/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/CachePruning.cpp.o
[27/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APFloat.cpp.o
[28/3313] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APInt.cpp.o
[29/3313] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/ItaniumDemangle.cpp.o
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-71120-3580089839/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 166 ms).
  Restored /nix/var/nix/builds/nix-71120-3580089839/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 167 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/store/vazw2msrb9anhxpa4k96ff92nh5566g6-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-71120-3580089839/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/vazw2msrb9anhxpa4k96ff92nh5566g6-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-71120-3580089839/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.76</pre>

libation
<pre>/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-20116-2848471153/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-20116-2848471153/source/Source/AaxDecrypter/AaxcDownloadConvertBase.cs(45,42): warning CS8602: Dereference of a possibly null reference. [/nix/var/nix/builds/nix-20116-2848471153/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-20116-2848471153/nuget.BMdcrK/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-20116-2848471153/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    3 Warning(s)
    1 Error(s)

Time Elapsed 00:00:03.87</pre>

python313Packages.clr-loader
<pre>/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=64472 initial&gt;
file = &lt;_io.BytesIO object at 0x10a3377e0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x109f67b00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x109f...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 7.39s =============</pre>

python314Packages.clr-loader
<pre>
obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=79764 initial&gt;
file = &lt;_io.BytesIO object at 0x10b534f90&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x10b347b60&gt;: it&#x27;s not the same object as test_common.example_netstandard
E       when serializing dict item &#x27;_fixture_function&#x27;
E       when serializing _pytest.fixtures.FixtureFunctionDefinition state
E       when serializing _pytest.fixtures.FixtureFunctionDefinition object
E       when serializing tuple item 0
E       when serializing dict item &#x27;_args&#x27;
E       when serializing multiprocessing.context.SpawnProcess state
E       when serializing multiprocessing.context.SpawnProcess object

/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x10b3...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.70s =============</pre>

radarr
<pre>        modules by path ./frontend/src/Styles/Themes/*.js 11.1 KiB 2 modules
        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 17125 ms
✨  Done in 19.04s.
Finished dotnetBuildHook
buildPhase completed in 49 seconds
Running phase: checkPhase
Executing dotnetCheckHook
==Test run for /nix/var/nix/builds/nix-69563-2420616682/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/player_setting.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1187: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

tests.dotnet.final-attrs.check-output
<pre>copying path &#x27;/nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt&#x27; from &#x27;https://cache.nixos.org&#x27;...
Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/7d4443qavf9wc4cj8dic3cv32dnrvmkg-dotnet-final-attrs-test-rec-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18           Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/7d4443qavf9wc4cj8dic3cv32dnrvmkg-dotnet-final-attrs-test-rec-output</pre>

tests.dotnet.final-attrs.output-matches-const
<pre>Checking:
buildDotnetModule produces the same output when called with attrs or a recursive function
--- /nix/store/sdvsgvzjr8n639ii9nwhcgwiwwssj44l-dotnet-final-attrs-test-rec
+++ /nix/store/i2drbshymb15i2cc9hv0blffkv7bbyx1-dotnet-final-attrs-test-const
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i2drbshymb15i2cc9hv0blffkv7bbyx1-dotnet-final-attrs-test-const
-: unexpected, at /nix/store/sdvsgvzjr8n639ii9nwhcgwiwwssj44l-dotnet-final-attrs-test-rec</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>copying path &#x27;/nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt&#x27; from &#x27;https://cache.nixos.org&#x27;...
Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/j8wqapdgb8g7xjqmz74r65syi628a8id-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33           Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/j8wqapdgb8g7xjqmz74r65syi628a8id-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>copying path &#x27;/nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt&#x27; from &#x27;https://cache.nixos.org&#x27;...
Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/cl60hglvdfhcd3iq8lcqsnfpzjghcavq-use-dotnet-from-env-fallback-test
+++ /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6            Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18 Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
-: unexpected, at /nix/store/cl60hglvdfhcd3iq8lcqsnfpzjghcavq-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/6ik9sbb68jqkyz12kp4j2avcfsy3g9hy-use-dotnet-from-env-root-test
+++ /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
-: unexpected, at /nix/store/6ik9sbb68jqkyz12kp4j2avcfsy3g9hy-use-dotnet-from-env-root-test</pre>
