From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumanpp: 2.0.0-rc3 -> 2.0.0-rc4 and fix build error in aarch64-darwin
Date: Tue, 21 Oct 2025 16:30:30 +0000
Message-ID: <448581.c3427563714@nixpkgs.nixlore.dev>
In-Reply-To: <448581@nixpkgs.nixlore.dev>
References: <448581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448581#issuecomment-3427563714
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448581`
Commit: [`2e120b50c1ac5cf8b7883bcfa6e0787943d6bbe5`](https://github.com/NixOS/nixpkgs/commit/2e120b50c1ac5cf8b7883bcfa6e0787943d6bbe5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e120b50c1ac5cf8b7883bcfa6e0787943d6bbe5..pull/448581/head))
Merge: [`d432cc97cf5f78f847c1f1c3f1a75d984bbb4345`](https://github.com/NixOS/nixpkgs/commit/d432cc97cf5f78f847c1f1c3f1a75d984bbb4345)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18690531767

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jumanpp

---

Error logs: `x86_64-linux`

jumanpp
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could NOT find Protobuf (missing: Protobuf_LIBRARIES) (found version &quot;6.32.1&quot;)
Detecting protobuf... FALSE
protobuf library: 6.32.1
protoc binary: /nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/bin/protoc
Not using Protobuf-based components
-- Eigen3... OK
CMake Error at libs/pathie-cpp/CMakeLists.txt:29 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- jumanpp

---

Error logs: `aarch64-linux`

jumanpp
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could NOT find Protobuf (missing: Protobuf_LIBRARIES) (found version &quot;6.32.1&quot;)
Detecting protobuf... FALSE
protobuf library: 6.32.1
protoc binary: /nix/store/5xy3ykz66axhh9fwllrpdyfag423flr3-protobuf-32.1/bin/protoc
Not using Protobuf-based components
-- Eigen3... OK
CMake Error at libs/pathie-cpp/CMakeLists.txt:29 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- jumanpp

---

Error logs: `x86_64-darwin`

jumanpp
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could NOT find Protobuf (missing: Protobuf_LIBRARIES) (found version &quot;6.32.1&quot;)
Detecting protobuf... FALSE
protobuf library: 6.32.1
protoc binary: /nix/store/92lnm00p6lpmwgbz3mn0l4zxma6ibx88-protobuf-32.1/bin/protoc
Not using Protobuf-based components
-- Eigen3... OK
CMake Error at libs/pathie-cpp/CMakeLists.txt:29 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- jumanpp

---

Error logs: `aarch64-darwin`

jumanpp
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could NOT find Protobuf (missing: Protobuf_LIBRARIES) (found version &quot;6.32.1&quot;)
Detecting protobuf... FALSE
protobuf library: 6.32.1
protoc binary: /nix/store/dglw92zg0pn829d9svzn5n9pdzi75vmh-protobuf-32.1/bin/protoc
Not using Protobuf-based components
-- Eigen3... OK
CMake Error at libs/pathie-cpp/CMakeLists.txt:29 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
