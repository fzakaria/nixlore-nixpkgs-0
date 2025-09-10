From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Wed, 10 Sep 2025 08:55:52 +0000
Message-ID: <441702.c3273986371@nixpkgs.nixlore.dev>
In-Reply-To: <441702@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#issuecomment-3273986371
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441702`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/17607535782

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ieda

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `aarch64-linux`

ieda
<pre>shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libreport_table.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libusage.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/liblef_service.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libgeometry_db.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libgraph.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libidb.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/liblog.so
shrinking /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib/libir_solver.so
checking for references to /build/ in /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10...
patching script interpreter paths in /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10
stripping (with command strip and flags -S -p) in  /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/lib /nix/store/91xcq3i1axf6rslihbz705klhh1jpcn0-iEDA-0.1.0-unstable-2025-09-10/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/fp4bszjavnlf2v14j5asdyv2b8igc5cf-stdenv-linux/setup: line 1759:  5826 Aborted                    (core dumped) $out/bin/iEDA -script $out/share/scripts/hello.tcl</pre>
