From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `nixStatic` (`pkgsStatic.llhttp`)
Date: Tue, 31 Mar 2026 04:03:37 +0000
Message-ID: <505176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505176
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs#nixStatic --refresh`

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/324541407

### Relevant log output

```console
these 27 derivations will be built:
  /nix/store/nrnixxcvvj0kv3alckwimvwr5q7bpqak-aws-sdk-cpp-static-x86_64-unknown-linux-musl-1.11.647.drv
  /nix/store/frd8d68f7p2sx2rqi4dljbqhvn3nvavs-nix-store-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/h5clggsgnciqiina9pz6b4xapmw7llz8-llhttp-static-x86_64-unknown-linux-musl-9.3.1.drv
  /nix/store/n6xk55qdjmcsphqwmrb9zs36x3grj1w3-libgit2-static-x86_64-unknown-linux-musl-1.9.2.drv
  /nix/store/z0hj45qadk603wn5dwrfxx39c72fmcay-nix-fetchers-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/iszx6nfcmf2bpp90di7qcf7hmkja6s09-nix-expr-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/nnz7hhi9ddp0ss6liwmn9312qdyslkrm-nix-store-c-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/0dajrymr879zv07dpd0va2fwv70rrcwv-nix-expr-c-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/18idhmm88dgv6gx677wv73cgfccgh7c0-nix-main-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/4xwx4bdngjvr88gpx8iyzgy85z4r0z6d-nix-flake-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/gf0ky1x2qwzhf89k6shp9gyasxvyj0yh-nix-fetchers-c-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/6s9gaqcr4vygb1m7paxwqcc2jacr0lmr-nix-flake-c-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/s9hv6z9zvh15bbwxq09simjkryj5whj7-nix-store-test-support-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/89pld358ns0x0w11v0si7b50prfmm6bj-nix-util-test-support-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/3bq0l08zbg1i5b7l7wr65p9wa338d2i1-nix-flake-tests-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/1aqvr7bf9q35f9cgmlm7pv7r95dlkc7w-nix-flake-tests-run.drv
  /nix/store/8yhq4s4dr0l6waqw7wjjixyn1z5i0ks3-nix-expr-tests-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/61w9cmr3xk5lbvc3m0wycx0pqackf91n-nix-expr-tests-run.drv
  /nix/store/6pfpm7bcv94g8xiz1s0d9cy0bdq42jy6-nix-main-c-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/6r866j4jjmjk4172a1s3n4z5ch1jidzl-nix-cmd-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/6y6wbk9zq0yl47wdrrm319ck1li286ri-nix-fetchers-tests-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/fhnirkdawlqi6vmvzlpq4ky9asgy9hkc-nix-store-tests-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/g7nw05jif6j2ywifjc91m0lhz0l12pn2-nix-functional-tests-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/pfplg1c5dnaryhdwyn89m5ydl47ppjrl-nix-fetchers-tests-run.drv
  /nix/store/qcavvz2nm6kq5wc14pqb5ggzsspsrdwm-nix-static-x86_64-unknown-linux-musl-2.31.3.drv
  /nix/store/zrqq4z7z6ahaq58h10ppwmshaipvax31-nix-store-tests-run.drv
  /nix/store/r0iv8m2zq4cv1r6qm2kzafskr7ab1rr7-nix-static-x86_64-unknown-linux-musl-2.31.3.drv
building '/nix/store/nrnixxcvvj0kv3alckwimvwr5q7bpqak-aws-sdk-cpp-static-x86_64-unknown-linux-musl-1.11.647.drv'...
building '/nix/store/h5clggsgnciqiina9pz6b4xapmw7llz8-llhttp-static-x86_64-unknown-linux-musl-9.3.1.drv'...
error: Cannot build '/nix/store/h5clggsgnciqiina9pz6b4xapmw7llz8-llhttp-static-x86_64-unknown-linux-musl-9.3.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ips7x5dhf0bzyx8vinxd9dqgg7d4y26x-llhttp-static-x86_64-unknown-linux-musl-9.3.1-dev
         /nix/store/md9rm735144zz6765v05h1s6ki4308cm-llhttp-static-x86_64-unknown-linux-musl-9.3.1
       Last 25 log lines:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_STATIC_LIBS
       >     BUILD_TESTING
       >     CMAKE_CROSSCOMPILING_EMULATOR
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_FIND_USE_PACKAGE_REGISTRY
       >     CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
       >
       > 
       > -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j24 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
       > [ 25%] Building C object CMakeFiles/llhttp_shared.dir/src/llhttp.c.o
       > [ 50%] Building C object CMakeFiles/llhttp_shared.dir/src/api.c.o
       > [ 75%] Building C object CMakeFiles/llhttp_shared.dir/src/http.c.o
       > [100%] Linking C shared library libllhttp.so
       > /nix/store/ghh9ph8sxhxmd908na3njl3sbmpnffn3-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/rf5dn8iw8phl0va794gi68z4pa8v9adl-x86_64-unknown-linux-musl-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-musl/15.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/ghh9ph8sxhxmd908na3njl3sbmpnffn3-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/llhttp_shared.dir/build.make:132: libllhttp.so.9.3.1] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/llhttp_shared.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/h5clggsgnciqiina9pz6b4xapmw7llz8-llhttp-static-x86_64-unknown-linux-musl-9.3.1.drv
error: Cannot build '/nix/store/n6xk55qdjmcsphqwmrb9zs36x3grj1w3-libgit2-static-x86_64-unknown-linux-musl-1.9.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4fw6lqvw9jarsj3k7h7ivbjf4psiivkc-libgit2-static-x86_64-unknown-linux-musl-1.9.2-lib
         /nix/store/i0ds7cf631pgzvwql49gcfcaksmjb4wn-libgit2-static-x86_64-unknown-linux-musl-1.9.2-dev
         /nix/store/rxkbvlrd4yzfz66qz5i7sjf93ck0glq2-libgit2-static-x86_64-unknown-linux-musl-1.9.2
error: Cannot build '/nix/store/z0hj45qadk603wn5dwrfxx39c72fmcay-nix-fetchers-static-x86_64-unknown-linux-musl-2.31.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/39ccjpdxrzs5x0vcmhsi09pzg6ivldwh-nix-fetchers-static-x86_64-unknown-linux-musl-2.31.3-dev
         /nix/store/4fzly438z3p18yk6kfjrpxjb3igg7acs-nix-fetchers-static-x86_64-unknown-linux-musl-2.31.3
error: Cannot build '/nix/store/6y6wbk9zq0yl47wdrrm319ck1li286ri-nix-fetchers-tests-static-x86_64-unknown-linux-musl-2.31.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bnrph512jnyyjclji1xi9icmi6addybi-nix-fetchers-tests-static-x86_64-unknown-linux-musl-2.31.3
error: Cannot build '/nix/store/r0iv8m2zq4cv1r6qm2kzafskr7ab1rr7-nix-static-x86_64-unknown-linux-musl-2.31.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/18vywdqkkm5djfx847ld3lgs3kwh8ayz-nix-static-x86_64-unknown-linux-musl-2.31.3-man
         /nix/store/np0f54hcvi22xd7dpl9bddg2v27bvki2-nix-static-x86_64-unknown-linux-musl-2.31.3-doc
         /nix/store/szq18ma947m0hzaw6p0b9934kj036x3g-nix-static-x86_64-unknown-linux-musl-2.31.3
         /nix/store/wh6gdgqv550sgy6fdx3qi29wf5z6byvp-nix-static-x86_64-unknown-linux-musl-2.31.3-dev
```

### Additional context

Tagging Nix maintainers because this breaks `nixStatic`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260318.fea3b36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/wasfs3790vk4l52zqwccbgsbmczbd6aj-source`

### Notify maintainers

@Artturin @philiptaron @lovesegfault @edolstra @Mic92 @tomberek @roberth @Ericson2314 @aduh95 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505176
