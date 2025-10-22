From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 00:52:18 +0000
Message-ID: <454144.c3430059191@nixpkgs.nixlore.dev>
In-Reply-To: <454144@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#issuecomment-3430059191
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454144 -p nexusmods-app.tests -p nexusmods-app-unfree.tests`
Commit: [`4b801b6cdd59fc5d1161a6fe985a1e8226577dbc`](https://github.com/NixOS/nixpkgs/commit/4b801b6cdd59fc5d1161a6fe985a1e8226577dbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b801b6cdd59fc5d1161a6fe985a1e8226577dbc..pull/454144/head))
Merge: [`ece5f84d33d16a12e8c2614e09a51dce357fe262`](https://github.com/NixOS/nixpkgs/commit/ece5f84d33d16a12e8c2614e09a51dce357fe262)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/18701708729

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nexusmods-app-unfree.tests.app
- nexusmods-app.tests.app

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nexusmods-app.tests.app

  :white_check_mark: 1 package built:

- nexusmods-app-unfree.tests.app

---

Error logs: `aarch64-linux`

nexusmods-app.tests.app
<pre>
Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.10)
[xUnit.net 00:00:00.12]   Discovering: NexusMods.Games.CreationEngine.Tests
[xUnit.net 00:00:00.19]   Discovered:  NexusMods.Games.CreationEngine.Tests
[xUnit.net 00:00:00.19]   Starting:    NexusMods.Games.CreationEngine.Tests
[xUnit.net 00:00:01.08]   Finished:    NexusMods.Games.CreationEngine.Tests
No test matches the given testcase filter `Category!=Disabled&amp;FlakeyTest!=True&amp;RequiresNetworking!=True&amp;FullyQualifiedName!=NexusMods.Games.StardewValley.Tests.SMAPIGameVersionDiagnosticEmitterTests.Test_TryGetLastSupportedSMAPIVersion&amp;FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstall...` in /build/source/tests/Games/NexusMods.Games.CreationEngine.Tests/bin/Release/net9.0/NexusMods.Games.CreationEngine.Tests.dll

  Run tests: &#x27;/build/source/tests/NexusMods.Backend.Tests/bin/Release/net9.0/NexusMods.Backend.Tests.dll&#x27; [net9.0|arm64]
  Passed! - Failed: 0, Passed: 1, Skipped: 0, Total: 1, Duration: 558ms

  Test run summary: Passed! - /build/source/tests/NexusMods.Backend.Tests/bin/Release/net9.0/NexusMods.Backend.Tests.dll (net9.0|arm64)
    total: 1
    failed: 0
    succeeded: 1
    skipped: 0
    duration: 604ms
  Tests succeeded: &#x27;/build/source/tests/NexusMods.Backend.Tests/bin/Release/net9.0/NexusMods.Backend.Tests.dll&#x27; [net9.0|arm64]</pre>
