From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Fri, 30 Oct 2026 17:39:29 +0000
Message-ID: <579247.c6529348825@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6529348825
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579247`
Commit: `ca20ab46f0cc808523a6f556e02060ee332c0e94`

---
### `aarch64-darwin`

  ⏩ 5 packages marked as broken and skipped:

- avalonia
- certdump
- kryptor
- pablodraw
- vscode-extensions.ms-azuretools.vscode-bicep

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 10 packages failed to build:

- bicep
- bicep-lsp
- discordchatexporter-desktop
- downkyicore
- jellyfin
- lidarr
- python313Packages.clr-loader
- python313Packages.pythonnet
- radarr
- undertalemodcli

  ✅ 205 packages built:

- asn1scc
- apps2samsung
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- archisteamfarm
- assetripper
- azure-artifacts-credprovider
- avalonia-ilspy
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- azure-functions-core-tools
- btcpayserver-altcoins
- ciderpress2
- btcpayserver
- csharp-ls
- csharpier
- csharprepl
- clps2c-compiler
- cyclonedx-cli
- dependency-track
- depotdownloader
- dafny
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
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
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
- empire-compiler
- duplicati
- fable
- famistudio
- fantomas
- changedetection-io
- fracjson
- formula
- garnet
- gh-gei
- git-credential-manager
- ersatztv
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- fsautocomplete
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- imewlconverter
- immichframe
- inklecate
- ilspycmd
- helion
- jackett
- jj-pre-push
- knossosnet
- juniper
- liborbispkg-pkgtool
- luarenamer
- lubelogger
- marksman
- mesen
- libation
- msbuild-structured-log-viewer
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- officecli
- msgraph-cli
- omnisharp-roslyn
- patchcil
- pinta
- msbuild
- openutau
- ps2patchelf
- prowlarr
- pre-commit
- python314Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng
- roslyn
- rockstarlang
- recyclarr
- rzls
- roslyn-ls
- sbom-tool
- seq-cli
- ryubing
- skeditor
- slsk-batchdl
- shoko
- sockseek
- sourcegit
- spotlight-downloader
- smtp4dev
- steam-lancache-prefill
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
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
- tests.dotnet.final-attrs.output-matches-const
- sonarr
- tkmm
- tone
- upgrade-assistant
- tshock
- vrcadvert
- torrentstream
- whisparr (whisparr_2)
- wiseunpacker
- yafc-ce
- whisparr_3

---

Error logs: `aarch64-darwin`

bicep
<pre>Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[14110] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/75pnka0678rmbglczjna1sg77sszqznz-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Bicep.IO -&gt; /nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.IO/bin/Release/net10.0/osx-arm64/Azure.Bicep.IO.dll
  Bicep.Core -&gt; /nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Core/bin/Release/net10.0/osx-arm64/Azure.Bicep.Core.dll
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Decompiler/bin/Release/net10.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

dyld[14110] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Referenced from : error : &lt;CC9A6E65-3A1E-32B0-A771-538363FEE3F5&gt; /nix/store/75pnka0678rmbglczjna1sg77sszqznz-Grpc.Tools-2.83.0/share/nuget/packages/grpc.tools/2.83.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-83223-583625854/source/src/Bicep.Local.Rpc/Bicep.Local.Rpc.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:33.02</pre>

bicep-lsp
<pre>  Bicep.Core -&gt; /nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Core/bin/Release/net8.0/osx-arm64/Azure.Bicep.Core.dll
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
  Bicep.Decompiler -&gt; /nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler/bin/Release/net8.0/osx-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.IO&#x27;. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.IO/Bicep.IO.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Core&#x27;. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Core/Bicep.Core.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler&#x27;. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
/nix/var/nix/builds/nix-83223-583649173/nuget.axVMAo/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj]
dyld[72606] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Referenced from : error : &lt;0F11E6CA-E6FF-37EA-BB15-B01B2A7213FE&gt; /nix/store/6sfy8i9fcq11h8mljbiqf56r8p2g2jkq-Grpc.Tools-2.69.0/share/nuget/packages/grpc.tools/2.69.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-83223-583649173/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj]
    6 Warning(s)
    3 Error(s)

Time Elapsed 00:00:22.74</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-83223-583644647/nuget.4BqzeR/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-83223-583644647/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:04.32</pre>

downkyicore
<pre>  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj (in 270 ms).
  Restored /nix/var/nix/builds/nix-83223-583644729/source/DownKyi/DownKyi.csproj (in 270 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
dyld[79321] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/7lg1xr89r8r2bnzbsz14sjv861y266qj-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]

Build FAILED.

dyld[79321] : error : Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]
  Referenced from : error : &lt;EE6F0047-CEB9-3B44-BA91-DB7136E57E86&gt; /nix/store/7lg1xr89r8r2bnzbsz14sjv861y266qj-Grpc.Tools-2.82.0/share/nuget/packages/grpc.tools/2.82.0/tools/macosx_x64/protoc [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]
  Reason : error : tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache), &#x27;/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file) [/nix/var/nix/builds/nix-83223-583644729/source/DownKyi.Core/DownKyi.Core.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:02.42</pre>

lidarr
<pre>    http (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 207 KiB 402 modules
webpack 5.95.0 compiled successfully in 12920 ms
✨  Done in 14.43s.
Finished dotnetBuildHook
buildPhase completed in 34 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-83223-583683532/source-patched/_tests/net8.0/osx-arm64/Lidarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>

python313Packages.clr-loader
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h80j6d5pbs22rqc3ndmlzqsq8ldaf021-clr_loader-0.3.1.tar.gz
source root is clr_loader-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1776534490 of file &quot;clr_loader-0.3.1/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-clr-loader-0.3.1: ERROR: pattern net8.0\;netstandard2.0 doesn&#x27;t match anything in file &#x27;example/example.csproj&#x27;</pre>

radarr
<pre>    http (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 230 KiB 420 modules
webpack 5.105.2 compiled successfully in 27030 ms
✨  Done in 29.48s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 18 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-83223-583684502/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>

undertalemodcli
<pre>    0 Error(s)

Time Elapsed 00:00:03.19
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-83223-583692659/source/UndertaleModLibTests/bin/Release/net10.0/osx-arm64/UndertaleModLibTests.dll (.NETCoreApp,Version=v10.0)
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.UpdateStatusAfterSocketErrorAndThrowException(SocketError error, Boolean disconnectOnFailure, String callerName)
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/vstest/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/vstest/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/vstest/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 207
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/vstest/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 184

Test Run Aborted.</pre>
