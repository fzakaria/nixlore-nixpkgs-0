From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: 1.0.24 -> 1.0.32
Date: Thu, 30 Jul 2026 00:14:45 +0000
Message-ID: <545155.c5124729213@nixpkgs.nixlore.dev>
In-Reply-To: <545155@nixpkgs.nixlore.dev>
References: <545155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545155#issuecomment-5124729213
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545155`
Commit: `e4637491d64a78c5cc982e5162509062d8bab9f9`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- downkyicore

---

downkyicore
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/DownKyi.Core/DownKyi.Core.csproj (in 179 ms).
  Restored /build/source/DownKyi/DownKyi.csproj (in 177 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
/build/nuget.HXpsJR/fallback/grpc.tools/2.82.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: &quot;/build/nuget.HXpsJR/fallback/grpc.tools/2.82.0/tools/linux_arm64/protoc&quot; exited with code 139. [/build/source/DownKyi.Core/DownKyi.Core.csproj]

Build FAILED.

/build/nuget.HXpsJR/fallback/grpc.tools/2.82.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: &quot;/build/nuget.HXpsJR/fallback/grpc.tools/2.82.0/tools/linux_arm64/protoc&quot; exited with code 139. [/build/source/DownKyi.Core/DownKyi.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.57</pre>
