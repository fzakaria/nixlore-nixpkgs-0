From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Backport 586420 to release 26.05
Date: Fri, 20 Nov 2026 14:42:48 +0000
Message-ID: <590548.c7042380260@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548#issuecomment-7042380260
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590548`
Commit: `1cadc5414f4467c58af256f76f3c257637484207`

---
### `aarch64-darwin`

  ⏩ 9 packages marked as broken and skipped:

- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 13 packages failed to build:

- bicep
- bicep-lsp
- changedetection-io
- lidarr
- jj-pre-push
- pre-commit
- pixieditor
- python313Packages.pyppeteer-ng
- pinta
- radarr
- python314Packages.pyppeteer-ng
- tt-smi
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 211 packages built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- assetripper
- archisteamfarm
- azure-artifacts-credprovider
- avalonia-ilspy
- bililiverecorder
- azure-functions-core-tools
- binary-object-scanner
- blendfarm
- bms-to-osu
- btcpayserver
- boogie (dotnetPackages.Boogie)
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- btcpayserver-altcoins
- cyclonedx-cli
- dependency-track
- depotdownloader
- discordchatexporter-cli
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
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
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dafny
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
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
- dotnetCorePackages.dotnet_8.vmr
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
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sigtool
- dotnetCorePackages.sdk_9_0_1xx-bin
- downkyicore
- duplicati
- famistudio
- fantomas
- formula
- ersatztv
- garnet
- fsautocomplete
- gh-gei
- github-runner
- godot-mono (godotPackages_4.godot-mono, godotPackages.godot-mono, godot_4-mono, godot_4_6-mono, godotPackages_4_6.godot-mono)
- git-credential-manager
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_7-mono (godotPackages_4_7.godot-mono)
- imewlconverter
- ilspycmd
- jackett
- immichframe
- juniper
- knossosnet
- jellyfin
- liborbispkg-pkgtool
- libation
- luarenamer
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msbuild
- nbxplorer
- msgraph-cli
- obj2tiles
- officecli
- netcoredbg
- n-m3u8dl-re
- patchcil
- omnisharp-roslyn
- openutau
- ps2patchelf
- python313Packages.clr-loader
- python313Packages.pythonnet
- prowlarr
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- rzls
- sbom-tool
- seq-cli
- skeditor
- ryubing
- slsk-batchdl
- shoko
- smtp4dev
- spotlight-downloader
- sourcegit
- sonarr
- steam-lancache-prefill
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tkmm
- tone
- tests.dotnet.final-attrs.output-matches-const
- tshock
- tests.dotnet.final-attrs.override-has-no-effect
- upgrade-assistant
- torrentstream
- whisparr (whisparr_2)
- whisparr_3
- vrcadvert
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

bicep
<pre>  Bicep.Core -&gt; /nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Core/bin/Release/net8.0/osx-arm64/Azure.Bicep.Core.dll
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler/bin/Release/net8.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.IO&#x27;. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Core&#x27;. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-47361-3765484332/nuget.MZt9Hb/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
dyld[70810] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Referenced from : error : &lt;211C370B-8866-3992-A323-2977BF118C71&gt; /nix/store/gkmlvfg2wxwix5njh0ljr846dmpzkwzh-Grpc.Tools-2.68.1/share/nuget/packages/grpc.tools/2.68.1/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-47361-3765484332/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
    6 Warning(s)
    3 Error(s)

Time Elapsed 00:00:15.32</pre>

bicep-lsp
<pre>  Bicep.Core -&gt; /nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Core/bin/Release/net8.0/osx-arm64/Azure.Bicep.Core.dll
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler/bin/Release/net8.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.IO&#x27;. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Core&#x27;. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-47361-3765524081/nuget.tvll3q/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
dyld[92791] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Referenced from : error : &lt;0F11E6CA-E6FF-37EA-BB15-B01B2A7213FE&gt; /nix/store/w2dqnpz5kzgx16z1rynd8wl80n39wi30-Grpc.Tools-2.69.0/share/nuget/packages/grpc.tools/2.69.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-47361-3765524081/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
    6 Warning(s)
    3 Error(s)

Time Elapsed 00:00:22.76</pre>

lidarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 207 KiB 402 modules
webpack 5.95.0 compiled successfully in 52878 ms
✨  Done in 57.32s.
Finished dotnetBuildHook
buildPhase completed in 2 minutes 0 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-47361-3765525068/source-patched/_tests/net8.0/osx-arm64/Lidarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.2 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>

pre-commit
<pre>
        start = time.time()
        ret, stdout = xargs.xargs(
            bash_cmd, print_pid * 5,
            target_concurrency=5,
            _max_length=len(&#x27; &#x27;.join(bash_cmd + print_pid)) + 1,
        )
        elapsed = time.time() - start
        assert ret == 0
        pids = stdout.splitlines()
        assert len(pids) == 5
        # It would take 0.5*5=2.5 seconds to run all of these in serial, so if it
        # takes less, they must have run concurrently.
&gt;       assert elapsed &lt; 2.5
E       assert 5.147680997848511 &lt; 2.5

tests/xargs_test.py:210: AssertionError
=========================== short test summary info ============================
FAILED tests/xargs_test.py::test_xargs_concurrency - def test_xargs_concurrency():
======== 1 failed, 714 passed, 1 skipped, 3 xfailed in 98.07s (0:01:38) ========</pre>

pixieditor
<pre>  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.ChangeableDocument/PixiEditor.ChangeableDocument.csproj (in 2 ms).
/nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor/PixiEditor.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix [/nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj]
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.Numerics/Drawie.Numerics.csproj (in 1 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.ChangeableDocument.Gen/PixiEditor.ChangeableDocument.Gen.csproj (in 112 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.Gen/PixiEditor.Gen.csproj (in 127 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.WasmApi.Gen/PixiEditor.WasmApi.Gen.csproj (in 35 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.RenderApi.OpenGl/Drawie.RenderApi.OpenGl.csproj (in 10 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.Interop.Avalonia.Core/Drawie.Interop.Avalonia.Core.csproj (in 5 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiParser/src/PixiParser/PixiParser.csproj (in 76 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/ColorPicker/src/ColorPicker.Models/ColorPicker.Models.csproj (in 2 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiParser/src/PixiParser.Skia/PixiParser.Skia.csproj (in 76 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.Interop.Avalonia/Drawie.Interop.Avalonia.csproj (in 11 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.Interop.Avalonia.OpenGl/Drawie.Interop.Avalonia.OpenGl.csproj (in 10 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/ColorPicker/src/ColorPicker.AvaloniaUI/ColorPicker.AvaloniaUI.csproj (in 3 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/ChunkyImageLib/ChunkyImageLib.csproj (in 6 ms).
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/Drawie/src/Drawie.Backend.Skia/Drawie.Backend.Skia.csproj (in 8 ms).
/nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix
  Restored /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.Extensions.CommonApi.Diagnostics/PixiEditor.Extensions.CommonApi.Diagnostics.csproj (in 166 ms).
  Failed to restore /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj (in 129 ms).
  Failed to restore /nix/var/nix/builds/nix-47361-3765519184/source/src/PixiEditor/PixiEditor.csproj (in 168 ms).</pre>

radarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 230 KiB 420 modules
webpack 5.105.2 compiled successfully in 41436 ms
✨  Done in 43.18s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 12 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-47361-3765519395/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.2 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>
