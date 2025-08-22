From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Fri, 22 Aug 2025 13:04:53 +0000
Message-ID: <433244.c3214314445@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3214314445
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433244`
Commit: [`954b774bb5eba412f1e930f9501721b866fab58b`](https://github.com/NixOS/nixpkgs/commit/954b774bb5eba412f1e930f9501721b866fab58b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/954b774bb5eba412f1e930f9501721b866fab58b..pull/433244/head))
Merge: [`e7b0737ae42c1fe5a2bebd0d91467a84e960a83c`](https://github.com/NixOS/nixpkgs/commit/e7b0737ae42c1fe5a2bebd0d91467a84e960a83c)

Logs: https://github.com/GGG-KILLER/nixpkgs-review-gha/actions/runs/17137392043

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- roslyn-ls

  :white_check_mark: 4 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.aspnetcore_10_0-bin)
- dotnet-runtime_10 (dotnetCorePackages.runtime_10_0, dotnetCorePackages.runtime_10_0-bin)
- dotnet-sdk_10 (dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-bin, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx, dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.generate-dotnet-sdk

---

Error logs: `x86_64-darwin`

roslyn-ls
<pre>  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 222 ms).
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 332 ms).
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.Tracing. No packages exist with this id in source(s): _nix [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.Process. No packages exist with this id in source(s): _nix [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.TraceSource. No packages exist with this id in source(s): _nix [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.IO.Pipes. No packages exist with this id in source(s): _nix [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Restored /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 112 ms).
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 9.0.7)
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.osx-x64 with version (= 9.0.7)
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 9.0.7)
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.osx-x64 with version (= 9.0.7)
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.osx-x64 with version (= 9.0.7)
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ]
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 103 ms).
  Restored /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/ExternalAccess/Copilot/Microsoft.CodeAnalysis.LanguageServer.ExternalAccess.Copilot.csproj (in 67 ms).
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-7576-291228281/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 363 ms).</pre>

---
### `aarch64-darwin` (sandbox = false)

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
<pre>  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 60 ms).
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 9.0.7) [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ] [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.osx-arm64 with version (= 9.0.7) [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ] [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 9.0.7) [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ] [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.osx-arm64 with version (= 9.0.7) [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ] [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.osx-arm64 with version (= 9.0.7) [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 9.0.8 ] [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1102:   - Found 0 version(s) in /nix/store/csnj88f0f00cxc45qc6yqnhx0gd0018b-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Workspaces/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Workspaces.csproj (in 34 ms).
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 34 ms).
  Failed to restore /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 47 ms).
  Restored /nix/build/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-5317-1740309466/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 26 ms).</pre>
