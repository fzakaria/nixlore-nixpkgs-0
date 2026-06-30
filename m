From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 1.2 -> 1.3
Date: Tue, 30 Jun 2026 19:08:40 +0000
Message-ID: <536845.c4847068455@nixpkgs.nixlore.dev>
In-Reply-To: <536845@nixpkgs.nixlore.dev>
References: <536845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536845#issuecomment-4847068455
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536845`
Commit: `6ebfec9d50fa4bbfc6b66f930db8294a05c4d110`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 1 package built:

- cling

---

Error logs: `x86_64-linux`

xeus-cling
<pre>cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j12 SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash
[  9%] Building CXX object CMakeFiles/xeus-cling.dir/src/xinterpreter.cpp.o
[ 18%] Building CXX object CMakeFiles/xeus-cling.dir/src/xparser.cpp.o
[ 27%] Building CXX object CMakeFiles/xeus-cling.dir/src/xholder_cling.cpp.o
[ 36%] Building CXX object CMakeFiles/xeus-cling.dir/src/xmagics/executable.cpp.o
[ 45%] Building CXX object CMakeFiles/xeus-cling.dir/src/xinput.cpp.o
[ 54%] Building CXX object CMakeFiles/xeus-cling.dir/src/xoptions.cpp.o
[ 63%] Building CXX object CMakeFiles/xeus-cling.dir/src/xmagics/execution.cpp.o
[ 72%] Building CXX object CMakeFiles/xeus-cling.dir/src/xmagics/os.cpp.o
/build/source/src/xmagics/executable.cpp:188:9: error: use of undeclared identifier &#x27;EmitBackendOutput&#x27;
  188 |         EmitBackendOutput(CI-&gt;getDiagnostics(), HeaderSearchOpts,
      |         ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/xeus-cling.dir/build.make:149: CMakeFiles/xeus-cling.dir/src/xmagics/executable.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:387: CMakeFiles/xeus-cling.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
