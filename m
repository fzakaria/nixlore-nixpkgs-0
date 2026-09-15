From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: september 2026 releases
Date: Tue, 15 Sep 2026 12:33:30 +0000
Message-ID: <561926.c5680221542@nixpkgs.nixlore.dev>
In-Reply-To: <561926@nixpkgs.nixlore.dev>
References: <561926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561926#issuecomment-5680221542
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561926`
Commit: `ee4d12a81b8ef5edc9fd099dfd14cfc13a8a7361`

---
### `aarch64-darwin`

  ⏩ 18 packages present in ofBorg's evaluation, but not found in the checkout:

- dotnetCorePackages.dotnet_10_0_3xx.aspnetcore
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_3xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_3xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_3xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_3xx.runtime
- dotnetCorePackages.dotnet_10_0_3xx.sdk
- dotnetCorePackages.dotnet_10_0_3xx.vmr
- dotnetCorePackages.sdk_10_0_3xx
- dotnetCorePackages.sdk_10_0_3xx-bin

  ⏩ 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps

  ❌ 6 packages failed to build:

- bicep
- discordchatexporter-desktop
- jj-pre-push
- lidarr
- undertalemodcli
- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 221 packages built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- assetripper
- archisteamfarm
- azure-artifacts-credprovider
- avalonia-ilspy
- azure-functions-core-tools
- bililiverecorder
- bicep-lsp
- binary-object-scanner
- blendfarm
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- ciderpress2
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- bms-to-osu
- dependency-track
- depotdownloader
- discordchatexporter-cli
- dafny
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_4xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_4xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_4xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_4xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnet-repl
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
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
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
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_4xx-bin)
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- duplicati
- empire-compiler
- changedetection-io
- fable
- famistudio
- fantomas
- ersatztv
- formula
- fracjson
- garnet
- downkyicore
- git-credential-manager
- fsautocomplete
- github-runner
- godot-mono (godotPackages_4.godot-mono, godotPackages.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- gh-gei
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- imewlconverter
- immichframe
- inklecate
- jackett
- ilspycmd
- jellyfin
- knossosnet
- liborbispkg-pkgtool
- libation
- juniper
- lubelogger
- marksman
- mesen
- luarenamer
- msbuild-structured-log-viewer
- msbuild
- nbxplorer
- netcoredbg
- obj2tiles
- officecli
- omnisharp-roslyn
- msgraph-cli
- patchcil
- openutau
- pinta
- n-m3u8dl-re
- ps2patchelf
- prowlarr
- python313Packages.clr-loader
- python313Packages.pythonnet
- pre-commit
- radarr
- recyclarr
- rockstarlang
- roslyn
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- roslyn-ls
- sbom-tool
- seq-cli
- ryubing
- skeditor
- slsk-batchdl
- shoko
- smtp4dev
- sourcegit
- spotlight-downloader
- steam-lancache-prefill
- rzls
- sonarr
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
- tests.dotnet.final-attrs.output-matches-const
- tkmm
- torrentstream
- tests.dotnet.final-attrs.override-has-no-effect
- tshock
- upgrade-assistant
- vrcadvert
- tone
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

bicep
<pre>/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↓ (actual) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1,4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		  &quot;…[Orange]&#x27;1.4&#x27;[Reset]…&quot; [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: 		              ↑ (expected) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed: Stack Trace: [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.LateBoundTestFramework.Throw(String message) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.TestFrameworkProvider.Throw(String message) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.DefaultAssertionStrategy.HandleFailure(String message) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWith(Func`1 failReasonFunc) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Execution.AssertionScope.FailWithPreFormatted(String formattedFailReason) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(IEnumerable`1 expected, String because, Object[] becauseArgs) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at FluentAssertions.Collections.GenericCollectionAssertions`3.SatisfyRespectively(Action`1[] elementInspectors) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at Bicep.Cli.UnitTests.Services.ReplEnvironmentTests.LoadFunctions_succeed() in /nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs:line 347 [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.RuntimeMethodHandle.InvokeMethod(Object target, Void** arguments, Signature sig, Boolean isConstructor) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:    at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr) [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Services/ReplEnvironmentTests.cs(347): error test failed:  [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
  Failed! - Failed: 2, Passed: 137, Skipped: 0, Total: 139, Duration: 1s 378ms - Bicep.Cli.UnitTests.dll (net8.0|arm64)
=/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/Bicep.Cli.UnitTests.dll : error run failed: Tests failed: &#x27;/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/bin/Release/net8.0/osx-arm64/TestResults/Bicep.Cli.UnitTests_net8.0_arm64.log&#x27; [net8.0|arm64] [/nix/var/nix/builds/nix-12982-533014064/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj]
</pre>

discordchatexporter-desktop
<pre>/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]

Build FAILED.

/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: The &quot;BundleTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018: System.InvalidOperationException: Bundle version &#x27;2.48.0.0&#x27; has more than 3 components. [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleProperties.set_Version(String value) in /_/MacBundle/BundleProperties.cs:line 56 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.CreateManifestFile() in /_/MacBundle/BundleTask.cs:line 173 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at MacBundle.BundleTask.Execute() in /_/MacBundle/BundleTask.cs:line 220 [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
/nix/var/nix/builds/nix-12982-533032667/nuget.aLsGjd/fallback/macbundle/1.0.0/build/MacBundle.targets(19,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-12982-533032667/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:05.17</pre>

jj-pre-push
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jj_pre_push-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jj_pre_push-0.5.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed jj_pre_push-0.5.1-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/hg7cj90i1aqn69zp25fvkd45sx2ci2qj-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

lidarr
<pre>06:00:34.1 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

06:00:34.1 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
06:00:34.1 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 5.1.0.0: Test execution complete
=  Passed should_not_be_valid_if_invalid_guid [1 ms]
  Passed should_not_be_valid_if_child_of_bin_folder [1 ms]
  Skipped should_not_be_valid_if_child_of_windows_folder [&lt; 1 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [&lt; 1 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [&lt; 1 ms]

Test Run Failed.
Total tests: 3052
     Passed: 3007
     Failed: 2
    Skipped: 43
 Total time: 36,5587 Seconds
=</pre>

undertalemodcli
<pre>  Passed UnderanalyzerTest.RoundTrip.TestSelfToBuiltin [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestOldVariableCallsError [&lt; 1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestVariableCalls [&lt; 1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestRoomInstanceParentheses [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestReadOnlyError [&lt; 1 ms]
[xUnit.net 00:00:00.38]   Finished:    UnderanalyzerTest
=  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewSetStatic [&lt; 1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestPostfixExpr [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestArrayIncrementEvenNewer [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestTrySwitchBreak [&lt; 1 ms]
  Passed UnderanalyzerTest.BytecodeContext_GenerateCode.TestNewRepeatGeneration [&lt; 1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestCompoundAssignments [1 ms]
  Passed UnderanalyzerTest.RoundTrip.TestTryDoUntilFinally [&lt; 1 ms]

Test Run Failed.
Total tests: 542
     Passed: 540
     Failed: 2
 Total time: 0,7103 Seconds
=</pre>
