From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Mon, 15 Dec 2025 12:29:17 +0000
Message-ID: <470522.c3655361260@nixpkgs.nixlore.dev>
In-Reply-To: <470522@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#issuecomment-3655361260
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `renode-unstable`, from the error logs it has a problem with dotnet 9.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470522`
Commit: `bdff57c9ffc4b1925858b2b737227d035cf6bcb5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- renode-unstable

  :white_check_mark: 1 package built:

- renode

---

Error logs: `x86_64-linux`

renode-unstable
<pre>/build/source/src/Infrastructure/src/Plugins/TracePlugin/Handlers/DefaultFunctionHandler.cs(46,5): warning SA1508: A closing brace should not be preceded by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1508.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Plugins/TracePlugin/TraceCommand.cs(26,5): warning SA1505: An opening brace should not be followed by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1505.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Plugins/TracePlugin/TraceCommand.cs(110,9): warning SA1508: A closing brace should not be preceded by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1508.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Plugins/TracePlugin/TraceCommand.cs(122,9): warning SA1505: An opening brace should not be followed by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1505.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Plugins/TracePlugin/TraceCommand.cs(142,9): warning SA1505: An opening brace should not be followed by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1505.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
CSC : warning SA0001: XML comment analysis is disabled due to project configuration (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA0001.md) [/build/source/src/Infrastructure/src/Plugins/TracePlugin/TracePlugin_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/LPC43xx_GPIO_Test.cs(187,5): warning SA1508: A closing brace should not be preceded by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1508.md) [/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/PeripheralsTests_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/STMCANTest.cs(145,9): warning SA1508: A closing brace should not be preceded by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1508.md) [/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/PeripheralsTests_NET.csproj::TargetFramework=net9.0]
/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/OpenTitan_AES_Test.cs(91,9): warning SA1508: A closing brace should not be preceded by a blank line. (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA1508.md) [/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/PeripheralsTests_NET.csproj::TargetFramework=net9.0]
CSC : warning SA0001: XML comment analysis is disabled due to project configuration (https://github.com/DotNetAnalyzers/StyleCopAnalyzers/blob/master/documentation/SA0001.md) [/build/source/src/Infrastructure/src/Emulator/Peripherals/Test/PeripheralsTests/PeripheralsTests_NET.csproj::TargetFramework=net9.0]
/build/source/src/Renode/Renode_NET.csproj(81,5): error MSB3073: The command &quot;cd Properties; ../../../tools/building/createAssemblyInfo.sh&quot; exited with code 2. [TargetFramework=net9.0]
/nix/store/b9fq54b1yqc3fk189imvmcckm46q4pl8-dotnet-sdk-9.0.308/share/dotnet/sdk/9.0.308/Microsoft.Common.CurrentVersion.targets(2137,5): error MSB4181: The &quot;MSBuild&quot; task returned false but did not log an error. [/build/source/src/Infrastructure/src/Emulator/Extensions/MonitorTests/MonitorTests_NET.csproj::TargetFramework=net9.0]
/build/source/src/Renode/Renode_NET.csproj(81,5): error MSB3073: The command &quot;cd Properties; ../../../tools/building/createAssemblyInfo.sh&quot; exited with code 2. [TargetFramework=net9.0]
/nix/store/b9fq54b1yqc3fk189imvmcckm46q4pl8-dotnet-sdk-9.0.308/share/dotnet/sdk/9.0.308/Microsoft.Common.CurrentVersion.targets(2137,5): error MSB4181: The &quot;MSBuild&quot; task returned false but did not log an error. [/build/source/src/Infrastructure/src/Emulator/Main/Tests/UnitTests/UnitTests_NET.csproj::TargetFramework=net9.0]
/nix/store/b9fq54b1yqc3fk189imvmcckm46q4pl8-dotnet-sdk-9.0.308/share/dotnet/sdk/9.0.308/Microsoft.Common.CurrentVersion.targets(2137,5): error MSB4181: The &quot;MSBuild&quot; task returned false but did not log an error. [/build/source/tests/unit-tests/RenodeTests/RenodeTests_NET.csproj::TargetFramework=net9.0]
/nix/store/b9fq54b1yqc3fk189imvmcckm46q4pl8-dotnet-sdk-9.0.308/share/dotnet/sdk/9.0.308/Microsoft.Common.CurrentVersion.targets(2137,5): error MSB4181: The &quot;MSBuild&quot; task returned false but did not log an error. [/build/source/src/Infrastructure/src/Emulator/Main/Tests/UnitTests/UnitTests_NET.csproj::TargetFramework=net9.0]
    799 Warning(s)
    6 Error(s)

Time Elapsed 00:02:46.26</pre>
