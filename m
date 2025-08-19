From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Tue, 19 Aug 2025 15:30:08 +0000
Message-ID: <433244.c3201234755@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3201234755
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433244`
Commit: `954b774bb5eba412f1e930f9501721b866fab58b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- roslyn-ls

  :white_check_mark: 12 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)

---

Error logs: `aarch64-darwin`

roslyn-ls
<pre>/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.18) [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.osx-arm64 with version (= 8.0.18) [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.18) [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.osx-arm64 with version (= 8.0.18) [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.osx-arm64 with version (= 8.0.18) [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 75 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj (in 62 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 104 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 145 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 110 ms).</pre>
