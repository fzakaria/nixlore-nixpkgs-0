From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.22.2390 -> 0.24.420
Date: Mon, 03 Nov 2025 05:23:13 +0000
Message-ID: <457986.c3478946676@nixpkgs.nixlore.dev>
In-Reply-To: <457986@nixpkgs.nixlore.dev>
References: <457986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457986#issuecomment-3478946676
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457986`
Commit: [`17203f796e2fb4942e9855324edd50542d020db2`](https://github.com/NixOS/nixpkgs/commit/17203f796e2fb4942e9855324edd50542d020db2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17203f796e2fb4942e9855324edd50542d020db2..pull/457986/head))
Merge: [`b4bfb6100a15f8f7ad3f83132fd670bc0778afb0`](https://github.com/NixOS/nixpkgs/commit/b4bfb6100a15f8f7ad3f83132fd670bc0778afb0)

Logs: https://github.com/yapxuan/nixpkgs-review-gha/actions/runs/19024594200

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jackett

---

Error logs: `x86_64-darwin`

jackett
<pre>buildPhase completed in 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-7386-266695820/source/src/Jackett.Test/bin/Release/net9.0/osx-x64/Jackett.Test.dll (.NETCoreApp,Version=v9.0)
=VSTest version 17.14.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 207
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 184

Test Run Aborted.
=</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jackett
