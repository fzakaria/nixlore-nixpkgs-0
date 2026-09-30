From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Wed, 30 Sep 2026 22:55:57 +0000
Message-ID: <564606.c5921135664@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5921135664
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564606`
Commit: `6f8b0bcbd6e845b6e22875c4448a255dc01c52c9`

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- avalonia
- grayjay
- jellyfin
- lidarr
- prowlarr
- tone
- tt-smi
- tt-system-tools

  :white_check_mark: 253 packages built:

- am2rlauncher
- archisteamfarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-artifacts-credprovider
- bicep
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- changedetection-io
- ciderpress2
- clion
- clps2c-compiler
- crossmacro
- crossmacro-daemon
- crosspatch
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- discordchatexporter-desktop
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
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-AspNetCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Crossgen2-linux-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-linux-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-linux-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-linux-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-linux-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-linux-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.dotnet_9.vmr
- duplicati
- eddie
- empire-compiler
- ersatztv
- fable
- famistudio
- fantomas
- formula
- fracjson
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-server
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- hedgemodmanager
- ilspycmd
- imewlconverter
- immichframe
- inklecate
- interlude
- jackett
- jj-pre-push
- juniper
- kavita
- knossosnet
- kryptor
- legendsviewer-next
- libation
- liborbispkg-pkgtool
- luarenamer
- lubelogger
- lumafly
- marksman
- mesen
- mqttmultimeter
- msbuild
- msbuild-structured-log-viewer
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- obj2tiles
- officecli
- omnisharp-roslyn
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- patchcil
- pbm
- pinta
- pixieditor
- pre-commit
- ps2patchelf
- pupdate
- python313Packages.clr-loader
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode
- renode-unstable
- retrospy
- rider
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- scarab
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- source2viewer-cli
- sourcegit
- spotlight-downloader
- steam-lancache-prefill
- stelliberty
- tagger
- technitium-dns-server
- technitium-dns-server-library
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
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
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- torrentstream
- tshock
- ultimate-doom-builder
- undercut-f1
- upgrade-assistant
- v2rayn
- vrcadvert
- whisparr
- windmill
- wiseunpacker
- yarnspinner-console

---

Error logs: `aarch64-linux`

avalonia
<pre>GenerateCppHeaders                 Skipped                // SkipReason: skipping CompileNative
Clean                              Succeeded     &lt; 1sec
CompileNative                      Skipped                // SkipReason: EnvironmentInfo.IsOsx
CompileHtmlPreviewer               Succeeded       0:44
Compile                            Succeeded      41:25
RunLeakTests                       Skipped                // SkipReason: (Not(Parameters.SkipTests) &amp;&amp; Parameters.IsRunningOnWindows)
RunToolsTests                      Succeeded       1:25
RunRenderTests                     Succeeded       3:21
RunCoreLibsTests                   Failed         16:30   // ProcessException: Process &#x27;dotnet&#x27; exited with code 1.
RunHtmlPreviewerTests              NotRun              
RunTests                           NotRun              
CreateIntermediateNugetPackages    NotRun              
CreateNugetPackages                NotRun              
ValidateApiDiff                    Skipped                // SkipReason: via --skip parameter
Package                            NotRun              
───────────────────────────────────────────────────────
Total                                             63:28
═══════════════════════════════════════════════════════
​
Build failed on 09/30/2026 20:33:18. (╯°□°）╯︵ ┻━┻</pre>

grayjay
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
  JustCef: downloading https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip
  /build/source/JustCef/ensure-justcef-linux.sh: line 40: curl: command not found
/build/source/JustCef/JustCef.csproj(73,5): error MSB3073: The command &quot;bash &quot;/build/source/JustCef/ensure-justcef-linux.sh&quot; &quot;https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/extracted&quot; &quot;1&quot;&quot; exited with code 127.
  JustCef: downloading https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip
  /build/source/JustCef/ensure-justcef-linux.sh: line 40: curl: command not found
/build/source/JustCef/JustCef.csproj(73,5): error MSB3073: The command &quot;bash &quot;/build/source/JustCef/ensure-justcef-linux.sh&quot; &quot;https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/extracted&quot; &quot;1&quot;&quot; exited with code 127.
  SyncShared -&gt; /build/source/SyncServer/SyncShared/bin/Release/net8.0/SyncShared.dll
  FUTO.MDNS -&gt; /build/source/FUTO.MDNS/FUTO.MDNS/bin/Release/net8.0/FUTO.MDNS.dll
  SyncClient -&gt; /build/source/SyncServer/SyncClient/bin/Release/net8.0/SyncClient.dll

Build FAILED.

/build/source/JustCef/JustCef.csproj(73,5): error MSB3073: The command &quot;bash &quot;/build/source/JustCef/ensure-justcef-linux.sh&quot; &quot;https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/extracted&quot; &quot;1&quot;&quot; exited with code 127.
/build/source/JustCef/JustCef.csproj(73,5): error MSB3073: The command &quot;bash &quot;/build/source/JustCef/ensure-justcef-linux.sh&quot; &quot;https://static.grayjay.app/justcef/1/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/JustCefNative-linux-arm64.zip&quot; &quot;obj/justcef/net8.0/1/linux-arm64/extracted&quot; &quot;1&quot;&quot; exited with code 127.
    0 Warning(s)
    2 Error(s)

Time Elapsed 00:00:53.62</pre>

lidarr
<pre>21:31:44.5 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
21:31:44.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

21:31:44.6 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
21:31:44.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
  Passed should_not_be_valid_if_invalid_guid [33 ms]
  Passed should_not_be_valid_if_child_of_bin_folder [37 ms]
  Skipped should_not_be_valid_if_child_of_windows_folder [34 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [28 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [2 ms]
NUnit Adapter 5.1.0.0: Test execution complete

Test Run Failed.
Total tests: 3058
     Passed: 3014
     Failed: 1
    Skipped: 43
 Total time: 10.1496 Minutes</pre>

prowlarr
<pre>Debug: Downloading update package from [http://download.sonarr.tv/v2/develop/mono/NzbDrone.develop.tar.gz] to [/build/source-patched/_tests/net8.0/linux-arm64/_temp_5274_639264018770199627_193/prowlarr_update/NzbDrone.develop.1.0.0.0.tar.gz]
Info: Verifying update package
Info: Update package verified successfully
Info: Extracting Update package
Info: Update package extracted successfully
Error: Update process failed NzbDrone.Core.Update.UpdateFailedException: Update Script: &#x27;/tmp/nzbdrone/update.sh&#x27; does not exist
   at NzbDrone.Core.Update.InstallUpdateService.InstallUpdateWithScript(String updateSandboxFolder) in ./NzbDrone.Core/Update/InstallUpdateService.cs:line 207
   at NzbDrone.Core.Update.InstallUpdateService.InstallUpdate(UpdatePackage updatePackage) in ./NzbDrone.Core/Update/InstallUpdateService.cs:line 148
   at NzbDrone.Core.Update.InstallUpdateService.Execute(ApplicationUpdateCommand message) in ./NzbDrone.Core/Update/InstallUpdateService.cs:line 295
Info: --- End: NzbDrone.Core.Test.UpdateTests.UpdateServiceFixture.should_throw_if_script_path_does_not_exist ---

  Passed should_throw_if_script_is_null [5 ms]
  Passed should_throw_if_script_path_does_not_exist [5 ms]

Test Run Failed.
Total tests: 546
     Passed: 540
     Failed: 1
    Skipped: 5
 Total time: 1.5200 Minutes</pre>
