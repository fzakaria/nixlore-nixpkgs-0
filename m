From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatcat: fix build with cmake-4
Date: Sat, 18 Oct 2025 17:15:54 +0000
Message-ID: <453161.c3418672842@nixpkgs.nixlore.dev>
In-Reply-To: <453161@nixpkgs.nixlore.dev>
References: <453161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453161#issuecomment-3418672842
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453161`
Commit: [`6209b29070531627e4c822d565a0e3779432e838`](https://github.com/NixOS/nixpkgs/commit/6209b29070531627e4c822d565a0e3779432e838) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6209b29070531627e4c822d565a0e3779432e838..pull/453161/head))
Merge: [`dacba32d1716700dd6717845de16ff1b24823576`](https://github.com/NixOS/nixpkgs/commit/dacba32d1716700dd6717845de16ff1b24823576)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18617780942

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fatcat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fatcat

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fatcat

---

Error logs: `x86_64-darwin`

fatcat
<pre>/nix/build/nix-6123-3169850411/source/src/FatUtils.h:35:55: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   35 |   s.erase(s.begin(), find_if(s.begin(), s.end(), not1(ptr_fun&lt;int, int&gt;(isspace))));
      |                                                       ^~~~~~~
/nix/build/nix-6123-3169850411/source/src/FatUtils.h:41:46: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   41 |   s.erase(find_if(s.rbegin(), s.rend(), not1(ptr_fun&lt;int, int&gt;(isspace))).base(), s.end());
      |                                              ^~~~~~~
In file included from /nix/build/nix-6123-3169850411/source/src/core/FatEntry.cpp:7:
/nix/build/nix-6123-3169850411/source/src/FatUtils.h:35:55: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   35 |   s.erase(s.begin(), find_if(s.begin(), s.end(), not1(ptr_fun&lt;int, int&gt;(isspace))));
      |                                                       ^~~~~~~
/nix/build/nix-6123-3169850411/source/src/FatUtils.h:41:46: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   41 |   s.erase(find_if(s.rbegin(), s.rend(), not1(ptr_fun&lt;int, int&gt;(isspace))).base(), s.end());
      |                                              ^~~~~~~
2 errors generated.
make[2]: *** [CMakeFiles/fatcat.dir/build.make:93: CMakeFiles/fatcat.dir/src/core/FatEntry.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 errors generated.
make[2]: *** [CMakeFiles/fatcat.dir/build.make:79: CMakeFiles/fatcat.dir/src/fatcat.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/fatcat.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fatcat

---

Error logs: `aarch64-darwin`

fatcat
<pre>/nix/build/nix-25920-3477190564/source/src/FatUtils.h:35:55: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   35 |   s.erase(s.begin(), find_if(s.begin(), s.end(), not1(ptr_fun&lt;int, int&gt;(isspace))));
      |                                                       ^~~~~~~
/nix/build/nix-25920-3477190564/source/src/FatUtils.h:41:46: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   41 |   s.erase(find_if(s.rbegin(), s.rend(), not1(ptr_fun&lt;int, int&gt;(isspace))).base(), s.end());
      |                                              ^~~~~~~
In file included from /nix/build/nix-25920-3477190564/source/src/core/FatEntry.cpp:7:
/nix/build/nix-25920-3477190564/source/src/FatUtils.h:35:55: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   35 |   s.erase(s.begin(), find_if(s.begin(), s.end(), not1(ptr_fun&lt;int, int&gt;(isspace))));
      |                                                       ^~~~~~~
/nix/build/nix-25920-3477190564/source/src/FatUtils.h:41:46: error: use of undeclared identifier &#x27;ptr_fun&#x27;
   41 |   s.erase(find_if(s.rbegin(), s.rend(), not1(ptr_fun&lt;int, int&gt;(isspace))).base(), s.end());
      |                                              ^~~~~~~
2 errors generated.
make[2]: *** [CMakeFiles/fatcat.dir/build.make:93: CMakeFiles/fatcat.dir/src/core/FatEntry.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 errors generated.
make[2]: *** [CMakeFiles/fatcat.dir/build.make:79: CMakeFiles/fatcat.dir/src/fatcat.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/fatcat.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
