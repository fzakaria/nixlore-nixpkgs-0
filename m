From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sat, 22 Nov 2025 17:38:25 +0000
Message-ID: <463065.c3566915745@nixpkgs.nixlore.dev>
In-Reply-To: <463065@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#issuecomment-3566915745
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#463065](https://github.com/NixOS/nixpkgs/pull/463065)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463065`
Commit: [`d168cb700175a6fbaf99cb752569ced69b2d8f1c`](https://github.com/NixOS/nixpkgs/commit/d168cb700175a6fbaf99cb752569ced69b2d8f1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d168cb700175a6fbaf99cb752569ced69b2d8f1c..pull/463065/head))
Merge: [`39887b91f5fc57acbbcc0a689fd82d313ba96cb8`](https://github.com/NixOS/nixpkgs/commit/39887b91f5fc57acbbcc0a689fd82d313ba96cb8)

Logs: https://github.com/dstremur/nixpkgs-review-gha/actions/runs/19562731037

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yafu

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yafu

---

Error logs: `aarch64-linux`

yafu
<pre>make[1]: Leaving directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm medsched.h
make[1]: Entering directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;medsched.h&#x27;.
make[1]: Leaving directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm siever-config.h
make[1]: Entering directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;siever-config.h&#x27;.
make[1]: Leaving directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm lasched.h
make[1]: Entering directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;lasched.h&#x27;.
make[1]: Leaving directory &#x27;/build/source/factor/lasieve5_64/athlon64&#x27;
gcc  -m64 -g -Ofast -march=native -I. -I/nix/store/94kbwqiyknss9qwmmsfmdlg5b43sjdlm-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc  -m64 -g -Ofast -march=native -I. -I/nix/store/94kbwqiyknss9qwmmsfmdlg5b43sjdlm-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc -c -o if.o if.c
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
gcc: error: unrecognized command-line option &#x27;-m64&#x27;
gcc: error: unrecognized command-line option &#x27;-m64&#x27;
gcc: error: unrecognized command-line option &#x27;-mavx2&#x27;
make: *** [Makefile:167: if.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yafu

---

Error logs: `x86_64-darwin`

yafu
<pre>make[1]: *** No rule to make target &#x27;bup&#x27;.  Stop.
make  -C asm 32bit.h
make[1]: Entering directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;32bit.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm medsched.h
make[1]: Entering directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;medsched.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm siever-config.h
make[1]: Entering directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;siever-config.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm lasched.h
make[1]: Entering directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;lasched.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-11206-3149141466/source/factor/lasieve5_64/athlon64&#x27;
gcc  -m64 -g -Ofast -march=native -I. -I/nix/store/9aci3wnpav8xnqhr7yjpp7d4djfxv0zp-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc  -m64 -g -Ofast -march=native -I. -I/nix/store/9aci3wnpav8xnqhr7yjpp7d4djfxv0zp-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc -c -o if.o if.c
make: gcc: No such file or directory
make: *** [Makefile:167: if.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yafu

---

Error logs: `aarch64-darwin`

yafu
<pre>make[1]: *** No rule to make target &#x27;bup&#x27;.  Stop.
make  -C asm 32bit.h
make[1]: Entering directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;32bit.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm medsched.h
make[1]: Entering directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;medsched.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm siever-config.h
make[1]: Entering directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;siever-config.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make  -C asm lasched.h
make[1]: Entering directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
make[1]: Nothing to be done for &#x27;lasched.h&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-4636-3222625437/source/factor/lasieve5_64/athlon64&#x27;
gcc  -m64 -g -Ofast -march=native -I. -I/nix/store/sbjmlsv2c215b15vakgv5b9i4ajrs7ys-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc  -m64 -g -Ofast -march=native -I. -I/nix/store/sbjmlsv2c215b15vakgv5b9i4ajrs7ys-gmp-with-cxx-6.3.0/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64 -I/usr/local/include -L/usr/local/lib -I/usr/local/include/boinc -c -o if.o if.c
make: gcc: No such file or directory
make: *** [Makefile:167: if.o] Error 127</pre>
