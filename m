From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: 1.5-unstable-2024-02-11 -> 1.7
Date: Mon, 20 Oct 2025 17:42:03 +0000
Message-ID: <453813.c3423117346@nixpkgs.nixlore.dev>
In-Reply-To: <453813@nixpkgs.nixlore.dev>
References: <453813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453813#issuecomment-3423117346
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453813`
Commit: [`e205307b4a5f1409f4cb967e66a10da5bd560c5c`](https://github.com/NixOS/nixpkgs/commit/e205307b4a5f1409f4cb967e66a10da5bd560c5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e205307b4a5f1409f4cb967e66a10da5bd560c5c..pull/453813/head))
Merge: [`6b56e6697cc014cf255820bd810c6fc171b74b20`](https://github.com/NixOS/nixpkgs/commit/6b56e6697cc014cf255820bd810c6fc171b74b20)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18659878931

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ptouch-print

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ptouch-print

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ptouch-print

---

Error logs: `x86_64-darwin`

ptouch-print
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
[ 20%] Generating de.gmo
-- Found Git: /nix/store/jllay36l7wbc5y76429n1n5sfdmy0frp-git-2.51.0/bin/git (found version &quot;2.51.0&quot;)
[ 20%] Built target git-version
[ 20%] Built target pofiles_1
[ 20%] Built target pot-update
[ 40%] Generating en.gmo
[ 60%] Building C object CMakeFiles/ptouch-print.dir/src/libptouch.c.o
[ 60%] Built target pofiles_2
[ 60%] Built target po-merge
[ 80%] Building C object CMakeFiles/ptouch-print.dir/src/ptouch-print.c.o
/nix/build/nix-7038-4167509461/ptouch-print/src/ptouch-print.c:20:10: fatal error: &#x27;argp.h&#x27; file not found
   20 | #include &lt;argp.h&gt;
      |          ^~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/ptouch-print.dir/build.make:93: CMakeFiles/ptouch-print.dir/src/ptouch-print.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:103: CMakeFiles/ptouch-print.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ptouch-print

---

Error logs: `aarch64-darwin`

ptouch-print
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
[ 20%] Generating de.gmo
-- Found Git: /nix/store/pm302wxb0pkwi006sz9dviw30mkz5y00-git-2.51.0/bin/git (found version &quot;2.51.0&quot;)
[ 20%] Built target git-version
[ 20%] Built target pofiles_1
[ 20%] Built target pot-update
[ 40%] Generating en.gmo
[ 60%] Building C object CMakeFiles/ptouch-print.dir/src/libptouch.c.o
[ 60%] Built target pofiles_2
[ 80%] Building C object CMakeFiles/ptouch-print.dir/src/ptouch-print.c.o
[ 80%] Built target po-merge
/nix/build/nix-6231-2095236865/ptouch-print/src/ptouch-print.c:20:10: fatal error: &#x27;argp.h&#x27; file not found
   20 | #include &lt;argp.h&gt;
      |          ^~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/ptouch-print.dir/build.make:93: CMakeFiles/ptouch-print.dir/src/ptouch-print.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:103: CMakeFiles/ptouch-print.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
