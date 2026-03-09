From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{protoletariat,kicad-python}: fix build
Date: Mon, 09 Mar 2026 17:46:24 +0000
Message-ID: <498079.c4025633386@nixpkgs.nixlore.dev>
In-Reply-To: <498079@nixpkgs.nixlore.dev>
References: <498079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498079#issuecomment-4025633386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498079`
Commit: `2240b280b68d81d82b1e04261882113be5903951`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist

  :white_check_mark: 12 packages built:

- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.mypy-protobuf_3_6
- python313Packages.mypy-protobuf_3_6.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist
- python314Packages.kicad-python
- python314Packages.kicad-python.dist
- python314Packages.mypy-protobuf_3_6
- python314Packages.mypy-protobuf_3_6.dist
- python314Packages.protoletariat
- python314Packages.protoletariat.dist

---

Error logs: `x86_64-linux`

atopile
<pre>-- CMAKE_CXX_FLAGS:  -O2
-- Configuring done (0.8s)
-- Generating done (0.0s)
-- Build files have been written to: /build/tmpnnxxgxlv/build
*** Building project with Ninja...
[25/25] Linking CXX shared module faebryk_core_cpp.cpython-313-x86_64-linux-gnu.so.cpp.oKa9kygi-python3.13-nanobind-2.11.0/lib/python3.13/site-packages/nanobind/src/nb_type.cpp.o[K[Kp.o
*** Installing project into wheel...
-- Install configuration: &quot;Release&quot;
-- Installing: /build/tmpnnxxgxlv/wheel/platlib/./faebryk_core_cpp.cpython-313-x86_64-linux-gnu.so
Successfully built atopile-0.12.5-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/atopile-0.12.5...OK
Repacking wheel as ./atopile-0.12.5-cp313-cp313-linux_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for atopile-0.12.5-cp313-cp313-linux_x86_64.whl
  - deprecated~=1.2.14 not satisfied by version 1.3.1</pre>

python314Packages.atopile
<pre>-- CMAKE_CXX_FLAGS:  -O2
-- Configuring done (0.9s)
-- Generating done (0.0s)
-- Build files have been written to: /build/tmpnkkmwos8/build
*** Building project with Ninja...
[25/25] Linking CXX shared module faebryk_core_cpp.cpython-314-x86_64-linux-gnu.so.cpp.oKgcippv-python3.14-nanobind-2.11.0/lib/python3.14/site-packages/nanobind/src/nb_type.cpp.oop.o
*** Installing project into wheel...
-- Install configuration: &quot;Release&quot;
-- Installing: /build/tmpnkkmwos8/wheel/platlib/./faebryk_core_cpp.cpython-314-x86_64-linux-gnu.so
Successfully built atopile-0.12.5-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/atopile-0.12.5...OK
Repacking wheel as ./atopile-0.12.5-cp314-cp314-linux_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for atopile-0.12.5-cp314-cp314-linux_x86_64.whl
  - deprecated~=1.2.14 not satisfied by version 1.3.1</pre>
