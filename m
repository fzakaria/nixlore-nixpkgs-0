From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ltrace
Date: Sat, 03 Oct 2026 07:34:39 +0000
Message-ID: <569695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569695
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix shell "github:NixOS/nixpkgs/nixos-unstable#ltrace"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347155220

### Relevant log output

```console
===  tests ===

Schedule of variations:
    unix

Running target unix
Using /nix/store/r6k5phawc36hcjxf9bnbm2jxgkakldqh-dejagnu-1.6.3/share/dejagnu/baseboards/unix.exp as board description file for target.
Using /nix/store/r6k5phawc36hcjxf9bnbm2jxgkakldqh-dejagnu-1.6.3/share/dejagnu/config/unix.exp as generic interface file for target.
Using /build/ltrace-0.7.91/testsuite/config/unix.exp as tool-and-target-specific interface file.
WARNING: Assuming target board is the local machine (which is probably wrong).
You may need to set your DEJAGNU environment variable.
Running /build/ltrace-0.7.91/testsuite/ltrace.main/XDG_CONFIG_DIRS.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/branch_func.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/filters.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/hello-vfork.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/main-internal.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/main-threaded.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/main-vfork.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/main.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/parameters.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/parameters2.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/parameters3.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/signals.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/system_call_params.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.main/system_calls.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/count-record.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.exp ...
compile failed for ltrace test, ./ltrace.minor/demangle-lib.cpp:23:1: warning: 'volatile'-qualified return type is deprecated [-Wvolatile]
   23 | volatile int Fv_Vi(void)        { return 0; }
      | ^~~~~~~~
Testcase compile failed, so all tests in this file will automatically fail.
FAIL: test case execution failed
exec sh -c {export LD_LIBRARY_PATH=/build/ltrace-0.7.91/testsuite/ltrace.minor;  /build/ltrace-0.7.91/testsuite/../ltrace -C -o /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle ;exit}Can't open /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle: No such file or directory
    while executing
"exec sh -c {export LD_LIBRARY_PATH=/build/ltrace-0.7.91/testsuite/ltrace.minor;  /build/ltrace-0.7.91/testsuite/../ltrace -C -o /build/ltrace-0.7.91/t..."
    invoked from within
"catch $command output"FAIL: Fail to find myclass::myclass in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::myclass in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::~myclass in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::Fi_i in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::Fis_i in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find new in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find delete in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::operator++ in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::operator++ in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::operator+ in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find myclass::operator= in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find nested::nested in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find nested::~nested in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
FAIL: Fail to find nested::Fi_i in /build/ltrace-0.7.91/testsuite/ltrace.minor/demangle.ltrace
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/libdl-simple.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/print-instruction-pointer.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/time-record-T.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/time-record-tt.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/time-record-ttt.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-clone.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-exec.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-fork.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-irelative.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/arm-singlestep.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/ia64-sigill.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/ppc-lwarx.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/signals.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/vfork-thread.exp ...

		===  Summary ===

# of expected passes		230
# of unexpected failures	15
# of unsupported tests		1
make[4]: *** [Makefile:498: check-DEJAGNU] Error 1
make[4]: Leaving directory '/build/ltrace-0.7.91/testsuite'
make[3]: *** [Makefile:599: check-am] Error 2
make[3]: Leaving directory '/build/ltrace-0.7.91/testsuite'
make[2]: *** [Makefile:405: check-recursive] Error 1
make[2]: Leaving directory '/build/ltrace-0.7.91/testsuite'
make[1]: *** [Makefile:601: check] Error 2
make[1]: Leaving directory '/build/ltrace-0.7.91/testsuite'
make: *** [Makefile:872: check-recursive] Error 1
```

### Additional context

_No response_

### System metadata

[Hydra](http://nixos.org/hydra) 0.1.20260827.d1e8d11 (using nix-2.35.3 and nix-eval-jobs-2.35.1).

### Notify maintainers

:(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569695
