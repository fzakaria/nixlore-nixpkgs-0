From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Tue, 19 Aug 2025 14:34:35 +0000
Message-ID: <433244.c3201024318@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3201024318
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433244`
Commit: `954b774bb5eba412f1e930f9501721b866fab58b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- roslyn-ls

  :white_check_mark: 13 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)

---

Error logs: `x86_64-linux`

roslyn-ls
<pre>  Restored /build/source/src/LanguageServer/ExternalAccess/Copilot/Microsoft.CodeAnalysis.LanguageServer.ExternalAccess.Copilot.csproj (in 376 ms).
  Restored /build/source/src/Features/ExternalAccess/AspNetCore/Microsoft.CodeAnalysis.ExternalAccess.AspNetCore.csproj (in 354 ms).
  Failed to restore /build/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj (in 367 ms).
  Failed to restore /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 354 ms).
  Failed to restore /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 382 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 384 ms).
  Failed to restore /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 386 ms).
  Failed to restore /build/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 397 ms).
  Failed to restore /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 383 ms).
  Failed to restore /build/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 408 ms).
  Failed to restore /build/source/src/Features/Core/Portable/Microsoft.CodeAnalysis.Features.csproj (in 400 ms).
  Failed to restore /build/source/src/Workspaces/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Workspaces.csproj (in 392 ms).
  Failed to restore /build/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 380 ms).
  Failed to restore /build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 408 ms).
  Failed to restore /build/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 417 ms).
  Failed to restore /build/source/src/LanguageServer/ExternalAccess/CompilerDeveloperSDK/Microsoft.CodeAnalysis.ExternalAccess.CompilerDeveloperSDK.csproj (in 354 ms).
  Failed to restore /build/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 400 ms).
  Failed to restore /build/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 376 ms).
  Failed to restore /build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 408 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 431 ms).</pre>
