From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build
Date: Tue, 10 Mar 2026 18:29:57 +0000
Message-ID: <497918.c4033564484@nixpkgs.nixlore.dev>
In-Reply-To: <497918@nixpkgs.nixlore.dev>
References: <497918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497918#issuecomment-4033564484
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497918`
Commit: [`9a976eea26c93d8e69d48b86bb768b94bc3dd638`](https://github.com/NixOS/nixpkgs/commit/9a976eea26c93d8e69d48b86bb768b94bc3dd638) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a976eea26c93d8e69d48b86bb768b94bc3dd638..pull/497918/head))
Merge: [`b3df5e6afbad5cf2d3c27385618f53eecbb024bf`](https://github.com/NixOS/nixpkgs/commit/b3df5e6afbad5cf2d3c27385618f53eecbb024bf)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22917656107

---
### `x86_64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 1 package built:

- osrm-backend

---
### `aarch64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 1 package built:

- osrm-backend

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- osrm-backend

---

Error logs: `x86_64-darwin`

osrm-backend
<pre>
  Error running link command: no such file or directorymake[2]: ***
  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/nix/build/nix-7973-277623912/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/nix/build/nix-7973-277623912/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- osrm-backend

---

Error logs: `aarch64-darwin`

osrm-backend
<pre>
  Error running link command: no such file or directorymake[2]: ***
  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/nix/build/nix-19536-788384318/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/nix/build/nix-19536-788384318/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>
