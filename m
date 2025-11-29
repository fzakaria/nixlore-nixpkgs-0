From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqtree: 2.3.6 -> 3.0.1
Date: Sat, 29 Nov 2025 21:26:24 +0000
Message-ID: <466377.c3591949100@nixpkgs.nixlore.dev>
In-Reply-To: <466377@nixpkgs.nixlore.dev>
References: <466377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466377#issuecomment-3591949100
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466377`
Commit: [`f209490ff9b50070dd258fb5165516ab5097fc37`](https://github.com/NixOS/nixpkgs/commit/f209490ff9b50070dd258fb5165516ab5097fc37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f209490ff9b50070dd258fb5165516ab5097fc37..pull/466377/head))
Merge: [`6cd030d6edd992651521719c5ef88e0fd2d0586c`](https://github.com/NixOS/nixpkgs/commit/6cd030d6edd992651521719c5ef88e0fd2d0586c)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/19789407430

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iqtree

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- iqtree

---

Error logs: `x86_64-darwin`

iqtree
<pre>Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 49%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/scanner.cpp.o
[ 49%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/scanscalar.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 49%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/scantag.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 50%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/scantoken.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 50%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/simplekey.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 50%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/singledocparser.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 51%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/stream.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 51%] Building CXX object yaml-cpp/CMakeFiles/yaml-cpp.dir/src/tag.cpp.o
Warning: supplying the --target x86_64-apple-macos10.12 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[ 52%] Linking CXX static library libyaml-cpp.a
[ 52%] Built target yaml-cpp
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
