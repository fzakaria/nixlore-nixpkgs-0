From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: july 2025 releases part 2
Date: Mon, 21 Jul 2025 22:00:46 +0000
Message-ID: <426786.c3099432170@nixpkgs.nixlore.dev>
In-Reply-To: <426786@nixpkgs.nixlore.dev>
References: <426786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426786#issuecomment-3099432170
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426786`
Commit: `aed471da9a42a53cb67a0313065eb3a7b377fdcf`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ArchiSteamFarm

  :white_check_mark: 26 packages built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- depotdownloader
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-repl
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- garnet
- libation
- n-m3u8dl-re
- patchcil
- recyclarr
- roslyn-ls
- ryubing
- rzls
- sourcegit
- tkmm

---

Error logs: `aarch64-darwin`

ArchiSteamFarm
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing dotnetCheckHook
=Test run for /private/tmp/nix-build-ArchiSteamFarm-6.1.7.8.drv-0/source/ArchiSteamFarm.Tests/bin/Release/net9.0/ArchiSteamFarm.Tests.dll (.NETCoreApp,Version=v9.0)
=VSTest version 17.14.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.UpdateStatusAfterSocketErrorAndThrowException(SocketError error, Boolean disconnectOnFailure, String callerName)
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 207
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 184

Test Run Aborted.
=</pre>
