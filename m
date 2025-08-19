From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Tue, 19 Aug 2025 16:48:40 +0000
Message-ID: <433244.c3201482744@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3201482744
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433244`
Commit: [`954b774bb5eba412f1e930f9501721b866fab58b`](https://github.com/NixOS/nixpkgs/commit/954b774bb5eba412f1e930f9501721b866fab58b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/954b774bb5eba412f1e930f9501721b866fab58b..pull/433244/head))
Merge: [`d845ee06d49e94389b321c2b10c13ae643c02118`](https://github.com/NixOS/nixpkgs/commit/d845ee06d49e94389b321c2b10c13ae643c02118)

Logs: https://github.com/GGG-KILLER/nixpkgs-review-gha/actions/runs/17073323168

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
<pre>/build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Failed to restore /build/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 124 ms).
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj : error NU1102:   - Found 0 version(s) in /nix/store/c0mk0w4z17mr1sxq8n89i1nvjk8aq102-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Failed to restore /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 57 ms).
  Failed to restore /build/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 94 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 223 ms).</pre>

---
### `aarch64-linux`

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

Error logs: `aarch64-linux`

roslyn-ls
<pre>/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 8.0.18) [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 4 version(s) in _nix [ Nearest version: 8.0.19 ] [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/2r7i28ndk02rpmvfkv2pzpj0n6zk78b3-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Failed to restore /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 56 ms).
  Failed to restore /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 45 ms).
  Failed to restore /build/source/src/Features/Core/Portable/Microsoft.CodeAnalysis.Features.csproj (in 80 ms).
  Failed to restore /build/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 76 ms).</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.aspnetcore_10_0-bin)
- dotnet-runtime_10 (dotnetCorePackages.runtime_10_0, dotnetCorePackages.runtime_10_0-bin)
- dotnet-sdk_10 (dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-bin, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx, dotnetCorePackages.sdk_10_0_1xx-bin)
- roslyn-ls

  :white_check_mark: 1 package built:

- dotnetCorePackages.generate-dotnet-sdk

---
### `aarch64-darwin` (sandbox = true)

  :x: 13 packages failed to build:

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
- roslyn-ls
