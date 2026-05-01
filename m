From: "KotzaBoss" <KotzaBoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Fri, 01 May 2026 14:53:46 +0000
Message-ID: <463831.c4359883193@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-4359883193
X-GitHub-Login: KotzaBoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Godot 4.6 using [this](https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-3598082770) with `dotnetCorePackages.sdk_10_0-source` i get:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wmz2yyixp1x1f0clb6w63b511l1c9qd7-source
source root is source
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Project `GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj` removed from the solution.
  Determining projects to restore...
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.25) [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.5 ] [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
/build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj : error NU1102:   - Found 0 version(s) in /nix/store/ysqhrmb98ik3ykpf6r4dm6a7zni2fi7n-dotnet-sdk-10.0.105/share/dotnet/library-packs [/build/source/modules/mono/glue/GodotSharp/GodotSharp.sln]
  Restored /build/source/modules/mono/glue/GodotSharp/Godot.SourceGenerators.Internal/Godot.SourceGenerators.Internal.csproj (in 198 ms).
  Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharpEditor/GodotSharpEditor.csproj (in 182 ms).
  Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotSharp/GodotSharp.csproj (in 182 ms).
  Failed to restore /build/source/modules/mono/glue/GodotSharp/GodotPlugins/GodotPlugins.csproj (in 182 ms).
```
@Tomate0613 Is that similar to the error you got?
