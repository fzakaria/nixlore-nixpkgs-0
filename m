From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] allegro5: fix build with cmake 4
Date: Tue, 07 Oct 2025 10:29:18 +0000
Message-ID: <449324.c3376273769@nixpkgs.nixlore.dev>
In-Reply-To: <449324@nixpkgs.nixlore.dev>
References: <449324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449324#issuecomment-3376273769
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449324`
Commit: [`ea012a52067fe9f3cb86e0378b98189c8d3f877d`](https://github.com/NixOS/nixpkgs/commit/ea012a52067fe9f3cb86e0378b98189c8d3f877d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea012a52067fe9f3cb86e0378b98189c8d3f877d..pull/449324/head))
Merge: [`e67cfb06142b360526d158317ce1f5ea2365646f`](https://github.com/NixOS/nixpkgs/commit/e67cfb06142b360526d158317ce1f5ea2365646f)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18307617078

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- animatch
- opensurge

  :white_check_mark: 5 packages built:

- allegro5
- allegro5.dev
- dfhack (dwarf-fortress-full, dwarf-fortress-packages.dwarf-fortress-full)
- liberation-circuit
- sbclPackages.cl-liballegro-nuklear

---

Error logs: `x86_64-linux`

animatch
<pre>CMake Deprecation Warning at libsuperderpy/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- animatch
- opensurge

  :white_check_mark: 4 packages built:

- allegro5
- allegro5.dev
- liberation-circuit
- sbclPackages.cl-liballegro-nuklear

---

Error logs: `aarch64-linux`

animatch
<pre>CMake Deprecation Warning at libsuperderpy/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- animatch
- opensurge
- sbclPackages.cl-liballegro-nuklear

  :white_check_mark: 2 packages built:

- allegro5
- allegro5.dev

---

Error logs: `x86_64-darwin`

animatch
<pre>CMake Deprecation Warning at libsuperderpy/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- animatch
- opensurge
- sbclPackages.cl-liballegro-nuklear

  :white_check_mark: 2 packages built:

- allegro5
- allegro5.dev

---

Error logs: `aarch64-darwin`

animatch
<pre>CMake Deprecation Warning at libsuperderpy/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
