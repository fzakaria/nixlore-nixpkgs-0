From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.10.4 -> 2.10.12
Date: Fri, 22 Aug 2025 15:08:05 +0000
Message-ID: <435904.c3214710514@nixpkgs.nixlore.dev>
In-Reply-To: <435904@nixpkgs.nixlore.dev>
References: <435904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435904#issuecomment-3214710514
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or-tools doesn't like this CBC though, that's why I'm keeping it a draft for now:

```
- Detecting C compile features - done
-- ortools version: 9.12.9999
-- Build type: Release
-- Build C++ library: ON
-- Build Python: TRUE
-- Build Java: OFF
-- Build .Net: OFF
-- Build Flatzinc: ON
-- Build LP Parser: ON
-- Build MathOpt: ON
-- Build samples: ON
-- Build C++ samples: ON
-- Build Python samples: ON
-- Build Java samples: OFF
-- Build .Net samples: OFF
-- Build examples: ON
-- Build C++ examples: ON
-- Build Python examples: ON
-- Build Java examples: OFF
-- Build .Net examples: OFF
-- Build documentation: OFF
-- Install doc: ON
-- Build all dependencies: FALSE
-- Build ZLIB: OFF
-- Build abseil-cpp: OFF
-- Build protobuf: OFF
-- Build eigen3: OFF
-- Build re2: OFF
-- Build googletest: OFF
-- Build benchmark: OFF
-- BOP support: ON
-- COIN-OR support: ON
-- Build CoinUtils: OFF
-- Build Osi: OFF
-- Build Clp: OFF
-- Build Cgl: OFF
-- Build Cbc: OFF
-- GLOP support: ON
-- GLPK support: TRUE
-- Build GLPK: OFF
-- Gurobi support: ON
-- HiGHS support: ON
-- Build HiGHS: OFF
-- PDLP support: ON
-- Build PDLP: ON
-- SCIP support: FALSE
-- Build SCIP: OFF
-- CPLEX support: OFF
-- Xpress support: ON
-- C++: Build doc: OFF
-- Python: Build pybind11: FALSE
-- Python: Build pybind11_protobuf: OFF
-- Python: Build pybind11_abseil: OFF
-- Python: Generate stub file: ON
-- Python: Build doc: OFF
-- Python: Create venv: ON
-- Python: Allow venv to use system site packages: OFF
-- Python: Fetch dependencies: FALSE
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found ZLIB: /nix/store/97jdzvwjgwy2g4xcijimadl0vpj6laqh-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found ICU: /nix/store/vba83965m65n7wglxi4sik53ix3na93h-icu4c-76.1-dev/include (found version "76.1") found components: uc
-- Found GLPK: /nix/store/xhlj1ndvz6bxpipzwld6kzcvdjaavmcc-glpk-5.0/lib/libglpk.so
-- Found Python: /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter Development.Module
-- Performing Test HAS_FLTO
-- Performing Test HAS_FLTO - Success
-- Found pybind11: /nix/store/ns71850adq0py4lj08lgpa928512rlyy-python3.13-pybind11-2.13.6/include (found version "2.13.6")
-- Found Python3: /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter Development.Module
CMake Error at cmake/check_deps.cmake:74 (message):
  Target Coin::CbcSolver not available.
Call Stack (most recent call first):
  CMakeLists.txt:434 (include)


-- Configuring incomplete, errors occurred!
```
