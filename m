From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: 1.0.24 -> 1.0.32
Date: Wed, 29 Jul 2026 15:47:16 +0000
Message-ID: <545155.c5120191045@nixpkgs.nixlore.dev>
In-Reply-To: <545155@nixpkgs.nixlore.dev>
References: <545155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545155#issuecomment-5120191045
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545155`
Commit: `e4637491d64a78c5cc982e5162509062d8bab9f9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- downkyicore

---
### `aarch64-linux`

  :x: 1 package failed to build:

- downkyicore

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- downkyicore

---

downkyicore
<pre>

Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/DownKyi.Core/DownKyi.Core.csproj (in 522 ms).
  Restored /build/source/DownKyi/DownKyi.csproj (in 523 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
Executing dotnetBuildHook
/build/nuget.S31TBt/fallback/grpc.tools/2.82.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: &quot;/build/nuget.S31TBt/fallback/grpc.tools/2.82.0/tools/linux_arm64/protoc&quot; exited with code 139. [/build/source/DownKyi.Core/DownKyi.Core.csproj]

Build FAILED.

/build/nuget.S31TBt/fallback/grpc.tools/2.82.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: &quot;/build/nuget.S31TBt/fallback/grpc.tools/2.82.0/tools/linux_arm64/protoc&quot; exited with code 139. [/build/source/DownKyi.Core/DownKyi.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.72</pre>
