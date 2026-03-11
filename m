From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Wed, 11 Mar 2026 20:47:55 +0000
Message-ID: <497714.c4042114393@nixpkgs.nixlore.dev>
In-Reply-To: <497714@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#issuecomment-4042114393
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497714`
Commit: [`afa9e4673c733d94a8dcbb79fa935bd29f79b1b6`](https://github.com/NixOS/nixpkgs/commit/afa9e4673c733d94a8dcbb79fa935bd29f79b1b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afa9e4673c733d94a8dcbb79fa935bd29f79b1b6..pull/497714/head))
Merge: [`ac257c9851bad0bbf8da6bcb12f8577fb48cd0be`](https://github.com/NixOS/nixpkgs/commit/ac257c9851bad0bbf8da6bcb12f8577fb48cd0be)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/22973584545

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quaver

---
### `aarch64-linux`

  :x: 1 package failed to build:

- quaver

---

Error logs: `aarch64-linux`

quaver
<pre>/build/source/Wobble/SpriteFontPlus/src/SpriteFontPlus/SpriteFontPlus.csproj : warning NU1603: MonoGame.Extended 1.1.0 depends on Newtonsoft.Json (&gt;= 9.0.0) but Newtonsoft.Json 9.0.0 was not found. An approximate best match of Newtonsoft.Json 9.0.1 was resolved. [/build/source/Quaver/Quaver.csproj]
/build/source/Wobble/Wobble.Extended/Wobble.Extended.csproj : warning NU1603: MonoGame.Extended 1.1.0 depends on Newtonsoft.Json (&gt;= 9.0.0) but Newtonsoft.Json 9.0.0 was not found. An approximate best match of Newtonsoft.Json 9.0.1 was resolved. [/build/source/Quaver/Quaver.csproj]
/build/source/Wobble/SpriteFontPlus/src/SpriteFontPlus/SpriteFontPlus.csproj : warning NU1701: Package &#x27;MonoGame.Extended 1.1.0&#x27; was restored using &#x27;.NETFramework,Version=v4.6.1, .NETFramework,Version=v4.6.2, .NETFramework,Version=v4.7, .NETFramework,Version=v4.7.1, .NETFramework,Version=v4.7.2, .NETFramework,Version=v4.8, .NETFramework,Version=v4.8.1&#x27; instead of the project target framework &#x27;.NETStandard,Version=v2.1&#x27;. This package may not be fully compatible with your project. [/build/source/Quaver/Quaver.csproj]
/build/source/Wobble/Wobble.Extended/Wobble.Extended.csproj : warning NU1701: Package &#x27;MonoGame.Extended 1.1.0&#x27; was restored using &#x27;.NETFramework,Version=v4.6.1, .NETFramework,Version=v4.6.2, .NETFramework,Version=v4.7, .NETFramework,Version=v4.7.1, .NETFramework,Version=v4.7.2, .NETFramework,Version=v4.8, .NETFramework,Version=v4.8.1&#x27; instead of the project target framework &#x27;.NETStandard,Version=v2.1&#x27;. This package may not be fully compatible with your project. [/build/source/Quaver/Quaver.csproj]
  Restored /build/source/Quaver.Shared/Quaver.Shared.csproj (in 152 ms).
  Restored /build/source/Wobble/SpriteFontPlus/src/SpriteFontPlus/SpriteFontPlus.csproj (in 89 ms).
  Restored /build/source/Wobble/Wobble.Extended/Wobble.Extended.csproj (in 117 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
/nix/store/jicnccfhriq9yx0nph8vs7ggrzxgaljg-dotnet-sdk-8.0.418/share/dotnet/sdk/8.0.418/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(288,5): error NETSDK1032: The RuntimeIdentifier platform &#x27;linux-arm64&#x27; and the PlatformTarget &#x27;x64&#x27; must be compatible. [/build/source/Quaver/Quaver.csproj]

Build FAILED.

/nix/store/jicnccfhriq9yx0nph8vs7ggrzxgaljg-dotnet-sdk-8.0.418/share/dotnet/sdk/8.0.418/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(288,5): error NETSDK1032: The RuntimeIdentifier platform &#x27;linux-arm64&#x27; and the PlatformTarget &#x27;x64&#x27; must be compatible. [/build/source/Quaver/Quaver.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.38</pre>
