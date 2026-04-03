From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.332.0 -> 2.333.1
Date: Fri, 03 Apr 2026 10:26:15 +0000
Message-ID: <506237.c4182907268@nixpkgs.nixlore.dev>
In-Reply-To: <506237@nixpkgs.nixlore.dev>
References: <506237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506237#issuecomment-4182907268
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506237`
Commit: [`8fd3b75380c33cbf497f9ce39d66018ed39ff638`](https://github.com/NixOS/nixpkgs/commit/8fd3b75380c33cbf497f9ce39d66018ed39ff638) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fd3b75380c33cbf497f9ce39d66018ed39ff638..pull/506237/head))
Merge: [`8537a95a840f3e7124026b1ed8f9615aa05752de`](https://github.com/NixOS/nixpkgs/commit/8537a95a840f3e7124026b1ed8f9615aa05752de)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23941379586

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-runner

---

Error logs: `x86_64-darwin`

github-runner
<pre>/nix/store/2lcngvwr5wdbsan7jrn89dczjaa16aan-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-8872-3227913049/src/src/Test/Test.csproj]
/nix/store/2lcngvwr5wdbsan7jrn89dczjaa16aan-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-8872-3227913049/src/src/Test/Test.csproj]
    65 Warning(s)
    0 Error(s)

Time Elapsed 00:00:12.89
Finished dotnetBuildHook
buildPhase completed in 1 minutes 42 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-8872-3227913049/src/src/Test/bin/Release/net8.0/osx-x64/Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-runner

---

Error logs: `aarch64-darwin`

github-runner
<pre>/nix/store/idb734njbhmwcc0yg506jk411p0qsbxf-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-3452-1280306176/src/src/Test/Test.csproj]
/nix/store/idb734njbhmwcc0yg506jk411p0qsbxf-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-3452-1280306176/src/src/Test/Test.csproj]
/nix/store/idb734njbhmwcc0yg506jk411p0qsbxf-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-3452-1280306176/src/src/Test/Test.csproj]
    65 Warning(s)
    0 Error(s)

Time Elapsed 00:00:03.95
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-3452-1280306176/src/src/Test/bin/Release/net8.0/osx-arm64/Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>
