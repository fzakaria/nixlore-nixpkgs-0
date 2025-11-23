From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 2.1.5.5216 -> 2.3.0.5236
Date: Sun, 23 Nov 2025 19:42:39 +0000
Message-ID: <463572.c3568272656@nixpkgs.nixlore.dev>
In-Reply-To: <463572@nixpkgs.nixlore.dev>
References: <463572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463572#issuecomment-3568272656
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463572`
Commit: `5086f942982795e91c9dd0329cdc5fd9153815ec`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prowlarr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prowlarr

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- prowlarr

---

Error logs: `aarch64-darwin`

prowlarr
<pre>      modules by path ./frontend/src/Styles/ 16.7 KiB 7 modules
      + 4 modules
    + 6 modules
  css modules 126 KiB 256 modules
webpack 5.95.0 compiled successfully in 12346 ms
✨  Done in 13.39s.
Finished dotnetBuildHook
buildPhase completed in 32 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/var/nix/builds/nix-93422-563484583/source-patched/_tests/net8.0/osx-arm64/Prowlarr.Api.V1.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>
