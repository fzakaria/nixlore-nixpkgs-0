From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build
Date: Mon, 09 Mar 2026 16:17:52 +0000
Message-ID: <497918.c4024959397@nixpkgs.nixlore.dev>
In-Reply-To: <497918@nixpkgs.nixlore.dev>
References: <497918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497918#issuecomment-4024959397
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497918`
Commit: `9a976eea26c93d8e69d48b86bb768b94bc3dd638`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- osrm-backend

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

osrm-backend
<pre>
  Error running link command: no such file or directorymake[2]: ***
  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/nix/var/nix/builds/nix-54084-214162311/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/nix/var/nix/builds/nix-54084-214162311/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>
