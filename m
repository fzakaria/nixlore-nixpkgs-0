From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-collabora
Date: Sun, 19 Oct 2025 23:55:16 +0000
Message-ID: <453652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453652
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```sh
nix build -f . libreoffice-collabora
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310023235

### Relevant log output

```console
[LNK] CppunitTest/libtest_sc_ucalc_datatransformation.so
/nix/store/smkzrg2vvp3lng3hq7v9svfni5mnqjh2-bash-interactive-5.2p37/bin/bash: line 1: 221510 Segmentation fault      (core dumped) ( MAX_CONCURRENCY=4 MOZILLA_CERTIFICATE_FOLDER=dbm: SAL_DISABLE_SYNCHRONOUS_PRINTER_DETECTION=1 SAL_USE_VCLPLUGIN=svp LIBO_LANG=C LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}"$I/program:$I/program":$W/UnpackedTarball/cppunit/src/cppunit/.libs LO_RUNNING_UNIT_TEST=1 $W/LinkTarget/Executable/cppunittester $W/LinkTarget/CppunitTest/libtest_salhelper_testapi.so --headless "-env:BRAND_BASE_DIR=file://$S/instdir" "-env:BRAND_SHARE_SUBDIR=share" "-env:BRAND_SHARE_RESOURCE_SUBDIR=program/resource" "-env:UserInstallation=file://$W/CppunitTest/salhelper_testapi.test.user" "-env:CPPUNITTESTTARGET=$W/CppunitTest/salhelper_testapi.test" ) > $W/CppunitTest/salhelper_testapi.test.log 2>&1
[_RUN_____] (anonymous namespace)::Test::testCondition
(anonymous namespace)::Test::testCondition finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testConditionWaiterTimedout
(anonymous namespace)::Test::testConditionWaiterTimedout finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testORealDynamicLoader
(anonymous namespace)::Test::testORealDynamicLoader finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testSimpleReferenceObject
(anonymous namespace)::Test::testSimpleReferenceObject finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedCondition
(anonymous namespace)::Test::testDerivedCondition finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedConditionWaiterTimedout
(anonymous namespace)::Test::testDerivedConditionWaiterTimedout finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedSimpleReferenceObject
(anonymous namespace)::Test::testDerivedSimpleReferenceObject finished in: 0ms
[_RUN_____] (anonymous namespace)::TimerTest::test
(anonymous namespace)::TimerTest::test finished in: 5ms
OK (8)

No core file identified in directory /build/core/workdir/CppunitTest/salhelper_testapi.test.core
To show backtraces for crashes during test execution,
enable core files with:

   ulimit -c unlimited


Error: a unit test failed, please do one of:

make CppunitTest_salhelper_testapi CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_salhelper_testapi VALGRIND=memcheck
    # for memory checking
make CppunitTest_salhelper_testapi DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/build/core/solenv/gbuild/CppunitTest.mk:128: /build/core/workdir/CppunitTest/salhelper_testapi.test] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.05 (Warbler), 25.05.20251017.fc30262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ka13k2zhk09q32ip9aidyd20v48g90jk-source`

### Notify maintainers

@7c6f434c 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453652
