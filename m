From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: december 2025 updates
Date: Thu, 11 Dec 2025 13:15:26 +0000
Message-ID: <469483.c3641875427@nixpkgs.nixlore.dev>
In-Reply-To: <469483@nixpkgs.nixlore.dev>
References: <469483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469483#issuecomment-3641875427
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469483`
Commit: `f1357b82c80c1d567c636bc719aac8c1dba52b0d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ersatztv

  :white_check_mark: 65 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- binary-object-scanner
- csharp-ls
- depotdownloader
- discordchatexporter-desktop
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-ef
- dotnet-repl
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- eddie
- empire-compiler
- everest
- garnet
- grayjay
- jellyfin
- kavita
- libation
- lumafly
- msbuild
- n-m3u8dl-re
- naps2
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- pablodraw
- patchcil
- ps3-disc-dumper
- recyclarr
- roslyn
- roslyn-ls
- ryubing
- rzls
- sourcegit
- space-station-14-launcher
- spotlight-downloader
- technitium-dns-server
- technitium-dns-server-library
- tkmm
- undercut-f1
- windmill

---

Error logs: `x86_64-linux`

ersatztv
<pre>Processing post-creation actions...

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/ErsatzTV/ErsatzTV.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Internal.Assets with version (&gt;= 10.0.1)
/build/source/ErsatzTV/ErsatzTV.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.0 ]
/build/source/ErsatzTV/ErsatzTV.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qjcwx5f3gbm9h3wnlqrqiyr8q8mic2yl-dotnet-sdk-10.0.101/share/dotnet/library-packs
  Restored /build/source/ErsatzTV.FFmpeg/ErsatzTV.FFmpeg.csproj (in 274 ms).
  Restored /build/source/ErsatzTV.Core/ErsatzTV.Core.csproj (in 282 ms).
  Restored /build/source/ErsatzTV.Application/ErsatzTV.Application.csproj (in 341 ms).
  Restored /build/source/ErsatzTV.Infrastructure.MySql/ErsatzTV.Infrastructure.MySql.csproj (in 342 ms).
  Restored /build/source/ErsatzTV.Infrastructure.Sqlite/ErsatzTV.Infrastructure.Sqlite.csproj (in 343 ms).
  Restored /build/source/ErsatzTV.Scanner/ErsatzTV.Scanner.csproj (in 354 ms).
  Restored /build/source/ErsatzTV.Infrastructure/ErsatzTV.Infrastructure.csproj (in 359 ms).
  Failed to restore /build/source/ErsatzTV/ErsatzTV.csproj (in 369 ms).</pre>
