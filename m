From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Thu, 23 Oct 2025 17:04:54 +0000
Message-ID: <441702.c3438135848@nixpkgs.nixlore.dev>
In-Reply-To: <441702@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#issuecomment-3438135848
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441702`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/18755964077

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `x86_64-linux`

ieda
<pre>-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP: TRUE (found version &quot;4.5&quot;)
OPENMP FOUND
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
CMake Error at src/third_party/pybind11/CMakeLists.txt:8 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `aarch64-linux`

ieda
<pre>-- Check for working CXX compiler: /nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP: TRUE (found version &quot;4.5&quot;)
OPENMP FOUND
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
CMake Error at src/third_party/pybind11/CMakeLists.txt:8 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
