From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: july 2025 releases part 2
Date: Mon, 21 Jul 2025 17:36:28 +0000
Message-ID: <426786.c3097708915@nixpkgs.nixlore.dev>
In-Reply-To: <426786@nixpkgs.nixlore.dev>
References: <426786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426786#issuecomment-3097708915
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426786`
Commit: `e55a94bb70981337eda5e042e6469205f0dd9d80`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man

  :white_check_mark: 30 packages built:

- ArchiSteamFarm
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- csharp-ls
- depotdownloader
- discordchatexporter-desktop
- dotnet-repl
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- garnet
- grayjay
- kavita
- libation
- lumafly
- n-m3u8dl-re
- nexusmods-app
- nexusmods-app-unfree
- pablodraw
- patchcil
- ps3-disc-dumper
- recyclarr
- roslyn-ls
- ryubing
- rzls
- sourcegit
- space-station-14-launcher
- tkmm
- windmill

---

Error logs: `x86_64-linux`

dotnetCorePackages.dotnet_10.vmr
<pre>/build/dotnet-10.0.0-preview.6.25358.103/eng/init-detect-binaries.proj : warning : Audit source 'nuget.org' did not provide any vulnerability data.
/build/dotnet-10.0.0-preview.6.25358.103/eng/init-detect-binaries.proj : warning : Error occurred while getting package vulnerability data: Unable to load the service index for source https://api.nuget.org/v3/index.json.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): warning : The local source '/nix/store/xlhxpiwkr9jmlmqamy98idfzndyrr8cj-dotnet-stage0-sdk-10.0.100-preview.6.25358.103-artifacts/SourceBuildReferencePackages' doesn't exist.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): warning : Unable to load the service index for source https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-public/nuget/v3/index.json.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): warning : Unable to load the service index for source https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-eng/nuget/v3/index.json.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): warning : Unable to load the service index for source https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-libraries/nuget/v3/index.json.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): warning : The local source '/nix/store/xlhxpiwkr9jmlmqamy98idfzndyrr8cj-dotnet-stage0-sdk-10.0.100-preview.6.25358.103-artifacts/SourceBuildReferencePackages' doesn't exist.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error : Could not resolve SDK "Microsoft.DotNet.Arcade.Sdk". Exactly one of the probing messages below indicates why we could not resolve the SDK. Investigate and resolve that message to correctly specify the SDK.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   SDK resolver "Microsoft.DotNet.MSBuildWorkloadSdkResolver" returned null.
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   Unable to find package Microsoft.DotNet.Arcade.Sdk with version (= 10.0.0-beta.25302.104)
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   - Found 1 version(s) in Package source 1 [ Nearest version: 10.0.0-beta.25358.103 ]
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   - Found 0 version(s) in Package source 2
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   - Found 0 version(s) in dotnet-eng
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   - Found 0 version(s) in dotnet-libraries
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,3): error :   - Found 0 version(s) in dotnet-public
/build/dotnet-10.0.0-preview.6.25358.103/Directory.Build.props(11,31): error MSB4236: The SDK 'Microsoft.DotNet.Arcade.Sdk' specified could not be found. [/build/dotnet-10.0.0-preview.6.25358.103/eng/init-detect-binaries.proj]
    9 Warning(s)
    2 Error(s)

Time Elapsed 00:00:22.77</pre>
