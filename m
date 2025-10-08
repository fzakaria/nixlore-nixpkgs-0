From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshrimp: init at 2025.1-beta5.patch3.security2
Date: Wed, 08 Oct 2025 11:04:46 +0000
Message-ID: <434764.c3380997180@nixpkgs.nixlore.dev>
In-Reply-To: <434764@nixpkgs.nixlore.dev>
References: <434764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434764#issuecomment-3380997180
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434764`
Commit: [`93cffcc81902613df02a15ce363eda89935a5c85`](https://github.com/NixOS/nixpkgs/commit/93cffcc81902613df02a15ce363eda89935a5c85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93cffcc81902613df02a15ce363eda89935a5c85..pull/434764/head))
Merge: [`8a09240d6f67347bb11280a8a912ced661eb1415`](https://github.com/NixOS/nixpkgs/commit/8a09240d6f67347bb11280a8a912ced661eb1415)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341588507

---
### `x86_64-linux`

  :x: 1 package failed to build:

- iceshrimp

---

Error logs: `x86_64-linux`

iceshrimp
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/Iceshrimp.Parsing/Iceshrimp.Parsing.csproj (in 146 ms).
/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj : error NU1102: Unable to find package Microsoft.NET.Sdk.WebAssembly.Pack with version (&gt;= 9.0.9) [/build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj]
/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj]
/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.Mono.browser-wasm with version (= 9.0.9) [/build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj]
/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 9.0.8 ] [/build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj]
  Restored /build/source/Iceshrimp.Build/Iceshrimp.Build.csproj (in 45 ms).
  Restored /build/source/Iceshrimp.Shared/Iceshrimp.Shared.csproj (in 270 ms).
  Failed to restore /build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj (in 344 ms).
  Restored /build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj (in 598 ms).</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
