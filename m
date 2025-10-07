From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperion-ng: 2.0.16 -> 2.1.1
Date: Tue, 07 Oct 2025 15:25:28 +0000
Message-ID: <445903.c3377432058@nixpkgs.nixlore.dev>
In-Reply-To: <445903@nixpkgs.nixlore.dev>
References: <445903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445903#issuecomment-3377432058
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445903`
Commit: [`54fc1584f08c4b4e077b398e6ac9e9b1629b4a0e`](https://github.com/NixOS/nixpkgs/commit/54fc1584f08c4b4e077b398e6ac9e9b1629b4a0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54fc1584f08c4b4e077b398e6ac9e9b1629b4a0e..pull/445903/head))
Merge: [`a6aac54441d19b90815d3fc63f0c8642683e455a`](https://github.com/NixOS/nixpkgs/commit/a6aac54441d19b90815d3fc63f0c8642683e455a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18317417877

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperion-ng

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyperion-ng

---

Error logs: `aarch64-linux`

hyperion-ng
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Check for Iconv
-- Performing Test Iconv_IS_BUILT_IN
-- Performing Test Iconv_IS_BUILT_IN - Success
-- Found Iconv: built in to C library
-- Performing Test HIDAPI_ICONV_CONST
-- Performing Test HIDAPI_ICONV_CONST - Failed
-- HIDAPI version used: 0.15.0
CMake Error at dependencies/external/rpi_ws281x/CMakeLists.txt:1 (cmake_minimum_required):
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
