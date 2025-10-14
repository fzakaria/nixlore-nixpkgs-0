From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-mlir: init at 0.4.0.dev20250920
Date: Tue, 14 Oct 2025 03:22:05 +0000
Message-ID: <444813.c3399964534@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813#issuecomment-3399964534
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444813`
Commit: [`3799dbf9b269109127459e200707c8bb4594b084`](https://github.com/NixOS/nixpkgs/commit/3799dbf9b269109127459e200707c8bb4594b084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3799dbf9b269109127459e200707c8bb4594b084..pull/444813/head))
Merge: [`755d483b620c37fbcc641dcea6dd6e76eedb4fba`](https://github.com/NixOS/nixpkgs/commit/755d483b620c37fbcc641dcea6dd6e76eedb4fba)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480224707

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tt-metal
- tt-mlir

---

Error logs: `x86_64-linux`

tt-metal
<pre>-- CPM: Using local package Boost@1.87.0
-- Defined Boost::algorithm as an INTERFACE target.
-- Defined Boost::asio as an INTERFACE target.
-- Defined Boost::lockfree as an INTERFACE target.
-- Defined Boost::core as an INTERFACE target.
-- Defined Boost::container as an INTERFACE target.
-- Defined Boost::smart_ptr as an INTERFACE target.
-- Defined Boost::interprocess as an INTERFACE target.
-- CPM: Adding package yaml-cpp@0 (2f86d13775d119edbb69af52e5f566fd65c6953b)
CMake Error at build/_deps/yaml-cpp-src/CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tt-metal
- tt-mlir

---

Error logs: `aarch64-linux`

tt-metal
<pre>-- CPM: Using local package Boost@1.87.0
-- Defined Boost::algorithm as an INTERFACE target.
-- Defined Boost::asio as an INTERFACE target.
-- Defined Boost::lockfree as an INTERFACE target.
-- Defined Boost::core as an INTERFACE target.
-- Defined Boost::container as an INTERFACE target.
-- Defined Boost::smart_ptr as an INTERFACE target.
-- Defined Boost::interprocess as an INTERFACE target.
-- CPM: Adding package yaml-cpp@0 (2f86d13775d119edbb69af52e5f566fd65c6953b)
CMake Error at build/_deps/yaml-cpp-src/CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
