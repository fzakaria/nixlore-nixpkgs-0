From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkb-switch-i3: fix build with cmake4
Date: Fri, 17 Oct 2025 00:28:22 +0000
Message-ID: <452722.c3413345968@nixpkgs.nixlore.dev>
In-Reply-To: <452722@nixpkgs.nixlore.dev>
References: <452722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452722#issuecomment-3413345968
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452722`
Commit: [`254d43a0c2c648576a4f82e4793470ede68124b2`](https://github.com/NixOS/nixpkgs/commit/254d43a0c2c648576a4f82e4793470ede68124b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/254d43a0c2c648576a4f82e4793470ede68124b2..pull/452722/head))
Merge: [`f6dbf121659d9b787dcf470c5a7f087ff60cf8c5`](https://github.com/NixOS/nixpkgs/commit/f6dbf121659d9b787dcf470c5a7f087ff60cf8c5)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18578378847

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xkb-switch-i3

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-linux`

xkb-switch-i3
<pre>-- Looking for XOpenDisplay in /nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
CMake Error at i3ipc++/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xkb-switch-i3

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-linux`

xkb-switch-i3
<pre>-- Looking for XOpenDisplay in /nix/store/2d25x3y647d8j809p87kfbpql5rvp7qd-libx11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
CMake Error at i3ipc++/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib
