From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-open-capture: fix build with cmake4, modernize
Date: Sun, 19 Oct 2025 13:32:10 +0000
Message-ID: <453525.c3419670959@nixpkgs.nixlore.dev>
In-Reply-To: <453525@nixpkgs.nixlore.dev>
References: <453525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453525#issuecomment-3419670959
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453525`
Commit: [`2a4ab2708f5ef15f5b61b74e4ebd965b86ed3bec`](https://github.com/NixOS/nixpkgs/commit/2a4ab2708f5ef15f5b61b74e4ebd965b86ed3bec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a4ab2708f5ef15f5b61b74e4ebd965b86ed3bec..pull/453525/head))
Merge: [`56cf140d18d0b09cf5020f0e83fdaf0ff408897c`](https://github.com/NixOS/nixpkgs/commit/56cf140d18d0b09cf5020f0e83fdaf0ff408897c)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18630575456

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rtabmap
- zed-open-capture

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rtabmap
- zed-open-capture

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zed-open-capture

---

Error logs: `x86_64-darwin`

zed-open-capture
<pre>cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 40 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
[ 66%] Building CXX object CMakeFiles/zed_open_capture.dir/src/videocapture.cpp.o
[ 66%] Building CXX object CMakeFiles/zed_open_capture.dir/src/sensorcapture.cpp.o
clang++: warning: argument unused during compilation: &#x27;-no-pie&#x27; [-Wunused-command-line-argument]
clang++: clang++warning: : argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
warning: argument unused during compilation: &#x27;-no-pie&#x27; [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
/nix/build/nix-10274-675047057/source/src/videocapture.cpp:32:10: fatal error: &#x27;linux/usb/video.h&#x27; file not found
   32 | #include &lt;linux/usb/video.h&gt;  // for UVC_GET_CUR, UVC_SET_CUR, UVC_GET_LEN
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/zed_open_capture.dir/build.make:93: CMakeFiles/zed_open_capture.dir/src/videocapture.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/zed_open_capture.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zed-open-capture

---

Error logs: `aarch64-darwin`

zed-open-capture
<pre>-- Build files have been written to: /nix/build/nix-7655-2000738755/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/zed_open_capture.dir/src/videocapture.cpp.o
[ 66%] Building CXX object CMakeFiles/zed_open_capture.dir/src/sensorcapture.cpp.o
clang++: warning: argument unused during compilation: &#x27;-no-pie&#x27; [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: &#x27;-no-pie&#x27; [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
/nix/build/nix-7655-2000738755/source/src/videocapture.cpp:32:10: fatal error: &#x27;linux/usb/video.h&#x27; file not found
   32 | #include &lt;linux/usb/video.h&gt;  // for UVC_GET_CUR, UVC_SET_CUR, UVC_GET_LEN
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/zed_open_capture.dir/build.make:93: CMakeFiles/zed_open_capture.dir/src/videocapture.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/zed_open_capture.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
