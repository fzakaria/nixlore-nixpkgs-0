From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wml: 2.0.11 -> 2.32.0, adopt
Date: Tue, 11 Nov 2025 16:18:18 +0000
Message-ID: <460274.c3517687453@nixpkgs.nixlore.dev>
In-Reply-To: <460274@nixpkgs.nixlore.dev>
References: <460274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460274#issuecomment-3517687453
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460274`
Commit: [`cf34ede4a721d5cd5004f39ea3c46ece1d8f7803`](https://github.com/NixOS/nixpkgs/commit/cf34ede4a721d5cd5004f39ea3c46ece1d8f7803) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf34ede4a721d5cd5004f39ea3c46ece1d8f7803..pull/460274/head))
Merge: [`f7e66eb8a593eda5b8e324b18fc26db59d40268c`](https://github.com/NixOS/nixpkgs/commit/f7e66eb8a593eda5b8e324b18fc26db59d40268c)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/19271441714

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wml

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wml

---

Error logs: `x86_64-darwin`

wml
<pre>  925 | int getopt(int, char *const *, const char *);
      |     ^
/nix/build/nix-6872-1064276742/source/src/lib/getopt.c:928:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  928 | getopt (argc, argv, optstring)
      | ^
/nix/build/nix-6872-1064276742/source/src/lib/getopt.c:951:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  951 | getopt_long (argc, argv, options, long_options, opt_index)
      | ^
/nix/build/nix-6872-1064276742/source/src/lib/getopt.c:967:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  967 | getopt_long_only (argc, argv, options, long_options, opt_index)
      | ^
7 warnings and 2 errors generated.
[  6%] Generating freetable.1
make[2]: *** [wml_aux/iselect/CMakeFiles/iselect.dir/build.make:118: wml_aux/iselect/CMakeFiles/iselect.dir/__/__/lib/getopt.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:662: wml_aux/iselect/CMakeFiles/iselect.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  7%] Generating ipp.pl
[  7%] Built target pod_freetable
[  7%] Built target ipp_preproc
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wml

---

Error logs: `aarch64-darwin`

wml
<pre>      |     ^
/nix/build/nix-8022-2330894677/source/src/lib/getopt.c:928:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  928 | getopt (argc, argv, optstring)
      | ^
/nix/build/nix-8022-2330894677/source/src/lib/getopt.c:951:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  951 | getopt_long (argc, argv, options, long_options, opt_index)
      | ^
/nix/build/nix-8022-2330894677/source/src/lib/getopt.c:967:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  967 | getopt_long_only (argc, argv, options, long_options, opt_index)
      | ^
7 warnings and 2 errors generated.
[  6%] Built target preproc_freetable
make[2]: *** [wml_aux/iselect/CMakeFiles/iselect.dir/build.make:118: wml_aux/iselect/CMakeFiles/iselect.dir/__/__/lib/getopt.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:662: wml_aux/iselect/CMakeFiles/iselect.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  6%] Generating freetable.1
[  7%] Generating ipp.pl
[  7%] Built target pod_freetable
[  7%] Built target ipp_preproc
make: *** [Makefile:166: all] Error 2</pre>
