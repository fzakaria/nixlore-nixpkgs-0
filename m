From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.332.0 -> 2.333.0
Date: Mon, 06 Apr 2026 18:05:47 +0000
Message-ID: <501561.c4194062376@nixpkgs.nixlore.dev>
In-Reply-To: <501561@nixpkgs.nixlore.dev>
References: <501561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501561#issuecomment-4194062376
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501561`
Commit: [`1c50a42a6c43124cc0bb3bb8603fe7107b56da99`](https://github.com/NixOS/nixpkgs/commit/1c50a42a6c43124cc0bb3bb8603fe7107b56da99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c50a42a6c43124cc0bb3bb8603fe7107b56da99..pull/501561/head))
Merge: [`83aeeacd0b6e74a64b0fd741aee3f70dfb1cec53`](https://github.com/NixOS/nixpkgs/commit/83aeeacd0b6e74a64b0fd741aee3f70dfb1cec53)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24043621462

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-runner

---

Error logs: `aarch64-darwin`

github-runner
<pre>/nix/store/idb734njbhmwcc0yg506jk411p0qsbxf-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-4825-476733388/src/src/Test/Test.csproj]
/nix/store/idb734njbhmwcc0yg506jk411p0qsbxf-dotnet-sdk-8.0.419/share/dotnet/sdk/8.0.419/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/build/nix-4825-476733388/src/src/Test/Test.csproj]
    65 Warning(s)
    0 Error(s)

Time Elapsed 00:00:05.84
Finished dotnetBuildHook
buildPhase completed in 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-4825-476733388/src/src/Test/bin/Release/net8.0/osx-arm64/Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>
