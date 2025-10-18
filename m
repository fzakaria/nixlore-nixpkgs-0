From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luabind, eigen2, soi: fix build with cmake 4
Date: Sat, 18 Oct 2025 22:49:19 +0000
Message-ID: <452677.c3419001364@nixpkgs.nixlore.dev>
In-Reply-To: <452677@nixpkgs.nixlore.dev>
References: <452677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452677#issuecomment-3419001364
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452677`
Commit: [`070599299c38343820616f1a3e8c9a9f0af0bd00`](https://github.com/NixOS/nixpkgs/commit/070599299c38343820616f1a3e8c9a9f0af0bd00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/070599299c38343820616f1a3e8c9a9f0af0bd00..pull/452677/head))
Merge: [`eb59485e35cc56bbc66eb40dc357813643ac0fa3`](https://github.com/NixOS/nixpkgs/commit/eb59485e35cc56bbc66eb40dc357813643ac0fa3)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/18621864989

---
### `x86_64-linux`

  :x: 1 package failed to build:

- icesl

  :white_check_mark: 7 packages built:

- eigen2
- luabind
- luabind_luajit
- osmscout-server
- osrm-backend
- soi
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- eigen2
- luabind
- luabind_luajit
- osmscout-server
- osrm-backend
- soi
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- osrm-backend

  :white_check_mark: 4 packages built:

- eigen2
- luabind
- luabind_luajit
- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

osrm-backend
<pre>
  Error running link command: no such file or directorymake[2]: ***
  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/nix/build/nix-34648-2394591766/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/nix/build/nix-34648-2394591766/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- osrm-backend

  :white_check_mark: 4 packages built:

- eigen2
- luabind
- luabind_luajit
- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

osrm-backend
<pre>
  Error running link command: no such file or directorymake[2]: ***
  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/nix/build/nix-8115-3502455502/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/nix/build/nix-8115-3502455502/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>
