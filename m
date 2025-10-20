From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: fix build with cmake4
Date: Mon, 20 Oct 2025 20:26:28 +0000
Message-ID: <453906.c3423610198@nixpkgs.nixlore.dev>
In-Reply-To: <453906@nixpkgs.nixlore.dev>
References: <453906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453906#issuecomment-3423610198
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453906`
Commit: [`85e3755f2654a95baf95f8bb8e084660a27b0082`](https://github.com/NixOS/nixpkgs/commit/85e3755f2654a95baf95f8bb8e084660a27b0082) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85e3755f2654a95baf95f8bb8e084660a27b0082..pull/453906/head))
Merge: [`9967cc3d30e61cb8f05dba41f8e73e705fdf065d`](https://github.com/NixOS/nixpkgs/commit/9967cc3d30e61cb8f05dba41f8e73e705fdf065d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18663619339

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- translatelocally

---
### `aarch64-linux`

  :x: 1 package failed to build:

- translatelocally

---

Error logs: `aarch64-linux`

translatelocally
<pre>CMake Deprecation Warning at 3rd_party/bergamot-translator/3rd_party/marian-dev/src/3rd_party/ruy/third_party/cpuinfo/CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at 3rd_party/bergamot-translator/3rd_party/marian-dev/src/3rd_party/ruy/third_party/cpuinfo/deps/clog/CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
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
