From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.3.3 -> 2.3.5
Date: Mon, 09 Feb 2026 00:21:17 +0000
Message-ID: <479789.c3868658401@nixpkgs.nixlore.dev>
In-Reply-To: <479789@nixpkgs.nixlore.dev>
References: <479789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479789#issuecomment-3868658401
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479789`
Commit: `cf86b7930219e2a0e52847c3bcd6b8ff88082921`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wheelwizard

---

Error logs: `x86_64-linux`

wheelwizard
<pre>

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/WheelWizard/WheelWizard.csproj : warning NU1603: WheelWizard depends on Avalonia (&gt;= 11.2.5) but Avalonia 11.2.5 was not found. An approximate best match of Avalonia 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard/WheelWizard.csproj : warning NU1603: WheelWizard depends on Avalonia.Desktop (&gt;= 11.2.5) but Avalonia.Desktop 11.2.5 was not found. An approximate best match of Avalonia.Desktop 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard/WheelWizard.csproj : warning NU1603: WheelWizard depends on Avalonia.Fonts.Inter (&gt;= 11.2.5) but Avalonia.Fonts.Inter 11.2.5 was not found. An approximate best match of Avalonia.Fonts.Inter 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard.Test/WheelWizard.Test.csproj : warning NU1603: WheelWizard depends on Avalonia (&gt;= 11.2.5) but Avalonia 11.2.5 was not found. An approximate best match of Avalonia 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard/WheelWizard.csproj : warning NU1603: WheelWizard depends on Avalonia.Themes.Fluent (&gt;= 11.2.5) but Avalonia.Themes.Fluent 11.2.5 was not found. An approximate best match of Avalonia.Themes.Fluent 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard.Test/WheelWizard.Test.csproj : warning NU1603: WheelWizard depends on Avalonia.Desktop (&gt;= 11.2.5) but Avalonia.Desktop 11.2.5 was not found. An approximate best match of Avalonia.Desktop 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard.Test/WheelWizard.Test.csproj : warning NU1603: WheelWizard depends on Avalonia.Fonts.Inter (&gt;= 11.2.5) but Avalonia.Fonts.Inter 11.2.5 was not found. An approximate best match of Avalonia.Fonts.Inter 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard.Test/WheelWizard.Test.csproj : warning NU1603: WheelWizard depends on Avalonia.Themes.Fluent (&gt;= 11.2.5) but Avalonia.Themes.Fluent 11.2.5 was not found. An approximate best match of Avalonia.Themes.Fluent 11.3.11 was resolved. [/build/source/WheelWizard.sln]
/build/source/WheelWizard/WheelWizard.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.win-x64 with version (= 8.0.23) [/build/source/WheelWizard.sln]
/build/source/WheelWizard/WheelWizard.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.22 ] [/build/source/WheelWizard.sln]
  Restored /build/source/WheelWizard.Test/WheelWizard.Test.csproj (in 381 ms).
  Failed to restore /build/source/WheelWizard/WheelWizard.csproj (in 383 ms).</pre>
