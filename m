From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 22:46:18 +0000
Message-ID: <465158.c3634598013@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#issuecomment-3634598013
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465158`
Commit: [`d0028abcb760cc6f165c4cb51473cf85907cbb98`](https://github.com/NixOS/nixpkgs/commit/d0028abcb760cc6f165c4cb51473cf85907cbb98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0028abcb760cc6f165c4cb51473cf85907cbb98..pull/465158/head))
Merge: [`e85dbc019729ce4ae9a1c07da4e365eedf59e5ec`](https://github.com/NixOS/nixpkgs/commit/e85dbc019729ce4ae9a1c07da4e365eedf59e5ec)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20080657988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465158-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/f9xbazkggxp66c7v2j1yfpaym4gccbr8-marksman-2025-11-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465158-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/c18x4qsfwaj44dsdzmvdl7dsda2fz2x4-marksman-2025-11-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- marksman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- marksman

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- marksman

---

Error logs: `x86_64-darwin`

marksman
<pre>  Tests -&gt; /nix/build/nix-30296-4202104885/source/Tests/bin/Release/net9.0/osx-x64/Tests.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:33.91
Finished dotnetBuildHook
buildPhase completed in 1 minutes 52 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/build/nix-30296-4202104885/source/Tests/bin/Release/net9.0/osx-x64/Tests.dll (.NETCoreApp,Version=v9.0)
VSTest version 17.12.0 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- marksman

---

Error logs: `aarch64-darwin`

marksman
<pre>  Marksman -&gt; /nix/build/nix-8191-3511792582/source/Marksman/bin/Release/net9.0/osx-arm64/marksman.dll
  Tests -&gt; /nix/build/nix-8191-3511792582/source/Tests/bin/Release/net9.0/osx-arm64/Tests.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:05.64
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/build/nix-8191-3511792582/source/Tests/bin/Release/net9.0/osx-arm64/Tests.dll (.NETCoreApp,Version=v9.0)
VSTest version 17.12.0 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>
