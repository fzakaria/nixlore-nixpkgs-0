From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.0.0-2.25424.1 -> 5.0.0-2.25472.11
Date: Mon, 13 Oct 2025 15:16:33 +0000
Message-ID: <450331.c3397950608@nixpkgs.nixlore.dev>
In-Reply-To: <450331@nixpkgs.nixlore.dev>
References: <450331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450331#issuecomment-3397950608
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450331`
Commit: [`8fe314f409bb131ce88012189d26770259cb992e`](https://github.com/NixOS/nixpkgs/commit/8fe314f409bb131ce88012189d26770259cb992e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fe314f409bb131ce88012189d26770259cb992e..pull/450331/head))
Merge: [`ede5bae8c55df9b6a0b0c9d46446488bbf967595`](https://github.com/NixOS/nixpkgs/commit/ede5bae8c55df9b6a0b0c9d46446488bbf967595)

Logs: https://github.com/konradmalik/nixpkgs-review-gha/actions/runs/18470092557

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roslyn-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roslyn-ls

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- roslyn-ls

---

Error logs: `x86_64-darwin`

roslyn-ls
<pre>  Restored /nix/build/nix-12333-4203182147/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 2.86 sec).
  Restored /nix/build/nix-12333-4203182147/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 2.86 sec).
  Restored /nix/build/nix-12333-4203182147/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 201 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 201 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 252 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 252 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 494 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj (in 122 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Workspaces/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Workspaces.csproj (in 121 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 244 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 143 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 188 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 73 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/LanguageServer/ExternalAccess/CompilerDeveloperSDK/Microsoft.CodeAnalysis.ExternalAccess.CompilerDeveloperSDK.csproj (in 95 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Features/ExternalAccess/AspNetCore/Microsoft.CodeAnalysis.ExternalAccess.AspNetCore.csproj (in 64 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 119 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Features/Core/Portable/Microsoft.CodeAnalysis.Features.csproj (in 169 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 228 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 203 ms).
  Restored /nix/build/nix-12333-4203182147/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 152 ms).</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- roslyn-ls

---

Error logs: `aarch64-darwin`

roslyn-ls
<pre>  Restored /nix/build/nix-16784-3957543104/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 272 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 41 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 359 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 67 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/LanguageServer/ExternalAccess/Copilot/Microsoft.CodeAnalysis.LanguageServer.ExternalAccess.Copilot.csproj (in 31 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 39 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/LanguageServer/ExternalAccess/CompilerDeveloperSDK/Microsoft.CodeAnalysis.ExternalAccess.CompilerDeveloperSDK.csproj (in 27 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 41 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Features/ExternalAccess/AspNetCore/Microsoft.CodeAnalysis.ExternalAccess.AspNetCore.csproj (in 34 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 149 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 36 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 79 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Features/Core/Portable/Microsoft.CodeAnalysis.Features.csproj (in 62 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 125 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj (in 106 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 205 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 99 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Workspaces/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Workspaces.csproj (in 119 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 47 ms).
  Restored /nix/build/nix-16784-3957543104/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 31 ms).</pre>
