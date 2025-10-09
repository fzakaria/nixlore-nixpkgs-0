From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniz: 3.0.2 -> 3.1.0
Date: Thu, 09 Oct 2025 12:32:33 +0000
Message-ID: <450072.c3385655300@nixpkgs.nixlore.dev>
In-Reply-To: <450072@nixpkgs.nixlore.dev>
References: <450072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450072#issuecomment-3385655300
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450072`
Commit: [`ca1139d8a01eb624051e31202a9f7738664c91cd`](https://github.com/NixOS/nixpkgs/commit/ca1139d8a01eb624051e31202a9f7738664c91cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca1139d8a01eb624051e31202a9f7738664c91cd..pull/450072/head))
Merge: [`0ed3718c73eb4b5c3bd5cc52c2bc7c5d346b2e5a`](https://github.com/NixOS/nixpkgs/commit/0ed3718c73eb4b5c3bd5cc52c2bc7c5d346b2e5a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18372280546

---
### `x86_64-linux`

  :x: 1 package failed to build:

- edgetx

  :white_check_mark: 8 packages built:

- miniz
- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc
- tests.testers.hasPkgConfigModules.miniz-no-versionCheck
- tests.testers.hasPkgConfigModules.miniz-versions-match
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch

---

Error logs: `x86_64-linux`

edgetx
<pre>-- Found Threads: TRUE
-- Simulators library search path: ../lib/companion211
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
Fetched miniz source code from Github: /nix/store/3llrzjqvmcm363rksfvj1p9jbc3f79rm-source
CMake Error at /nix/store/8w97waa66wfs4jkcz7rrd1gwyzhn09wg-source/CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- edgetx

  :white_check_mark: 8 packages built:

- miniz
- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc
- tests.testers.hasPkgConfigModules.miniz-no-versionCheck
- tests.testers.hasPkgConfigModules.miniz-versions-match
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch

---

Error logs: `aarch64-linux`

edgetx
<pre>-- Found Threads: TRUE
-- Simulators library search path: ../lib/companion211
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
Fetched miniz source code from Github: /nix/store/3llrzjqvmcm363rksfvj1p9jbc3f79rm-source
CMake Error at /nix/store/8w97waa66wfs4jkcz7rrd1gwyzhn09wg-source/CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- miniz
- shader-slang
- shader-slang.dev
- shader-slang.doc
- tests.testers.hasPkgConfigModules.miniz-no-versionCheck
- tests.testers.hasPkgConfigModules.miniz-versions-match
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- miniz
- shader-slang
- shader-slang.dev
- shader-slang.doc
- tests.testers.hasPkgConfigModules.miniz-no-versionCheck
- tests.testers.hasPkgConfigModules.miniz-versions-match
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch
