From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs: 2025-04-26 -> 2025-09-13-2
Date: Sat, 25 Oct 2025 21:41:35 +0000
Message-ID: <445946.c3447785520@nixpkgs.nixlore.dev>
In-Reply-To: <445946@nixpkgs.nixlore.dev>
References: <445946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445946#issuecomment-3447785520
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445946`
Commit: `3d60f7f7825836ce488d847f2ab2e3440b499608`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tic-80

  :white_check_mark: 10 packages built:

- python312Packages.llm-tools-quickjs
- python312Packages.llm-tools-quickjs.dist
- python312Packages.quickjs
- python312Packages.quickjs.dist
- python313Packages.llm-tools-quickjs
- python313Packages.llm-tools-quickjs.dist
- python313Packages.quickjs
- python313Packages.quickjs.dist
- quickjs
- quickjs.info

---

Error logs: `aarch64-darwin`

tic-80
<pre>-- Checking for module &#x27;zlib&#x27;
--   Found zlib, version 1.3.1
-- Use system library: zlib
CMake Warning at cmake/zip.cmake:17 (message):
  System library kubazip not found
Call Stack (most recent call first):
  CMakeLists.txt:154 (include)

CMake Error at vendor/zip/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
