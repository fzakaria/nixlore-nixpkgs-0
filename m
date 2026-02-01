From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.rocksdict
Date: Sun, 01 Feb 2026 09:32:09 +0000
Message-ID: <485878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485878
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Mac failure, fine on linux.

I discovered this by building claude-code on the newest update in a github action.

I do not have a mac.

here is the PR where I was experiencing the issue

https://github.com/BirdeeHub/nix-wrapper-modules/pull/262

And the raw log link

https://productionresultssa9.blob.core.windows.net/actions-results/e7110221-ad73-4296-b71f-d38e6013fe3b/workflow-job-run-776ce411-0ed5-5abb-b486-aa216ee4fa69/logs/job/job-logs.txt?rsct=text%2Fplain&se=2026-02-01T09%3A37%3A15Z&sig=kOLGTQj0GkEOue5zgYzfdEYHYhbfNqLW6njqtp0O4vQ%3D&ske=2026-02-01T10%3A37%3A02Z&skoid=ca7593d4-ee42-46cd-af88-8b886a2f84eb&sks=b&skt=2026-02-01T06%3A37%3A02Z&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skv=2025-11-05&sp=r&spr=https&sr=b&st=2026-02-01T09%3A27%3A10Z&sv=2025-11-05

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320082599

### Relevant log output

```console
2026-02-01T08:31:28.3709970Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3711210Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
2026-02-01T08:31:28.3712490Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3714180Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3715410Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
2026-02-01T08:31:28.3716100Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
2026-02-01T08:31:28.3716800Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
2026-02-01T08:31:28.3718040Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3719760Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3721470Z     [1m[33mwarning[0m: librocksdb-sys@0.17.1+9.8.4: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:31:28.3722640Z     [1m[92m   Compiling[0m rocksdb v0.24.0 (/nix/var/nix/builds/nix-3115-1226997380/source/rust-rocksdb)
2026-02-01T08:31:28.3723150Z     [1m[92m   Compiling[0m RocksDict v0.3.29 (/nix/var/nix/builds/nix-3115-1226997380/source)
2026-02-01T08:31:28.3723620Z     [1m[92m    Finished[0m `release` profile [optimized] target(s) in 7m 16s
2026-02-01T08:31:28.3724300Z     📦 Built wheel for CPython 3.13 to /nix/var/nix/builds/nix-3115-1226997380/source/dist/rocksdict-0.3.29-cp313-cp313-macosx_14_0_arm64.whl
2026-02-01T08:31:28.3724760Z     Finished maturinBuildHook
2026-02-01T08:31:28.3724960Z     buildPhase completed in 7 minutes 18 seconds
2026-02-01T08:31:28.3725200Z     Running phase: pythonRuntimeDepsCheckHook
2026-02-01T08:31:28.3725490Z     @nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
2026-02-01T08:31:28.3725760Z     Executing pythonRuntimeDepsCheck
2026-02-01T08:31:28.3726080Z     Checking runtime dependencies for rocksdict-0.3.29-cp313-cp313-macosx_14_0_arm64.whl
2026-02-01T08:31:28.3726420Z     Finished executing pythonRuntimeDepsCheck
2026-02-01T08:31:28.3726650Z     Running phase: installPhase
2026-02-01T08:31:28.3726870Z     @nix { "action": "setPhase", "phase": "installPhase" }
2026-02-01T08:31:28.3727100Z     Executing pypaInstallPhase
2026-02-01T08:31:28.3727370Z     Successfully installed rocksdict-0.3.29-cp313-cp313-macosx_14_0_arm64.whl
2026-02-01T08:31:28.3727680Z     Finished executing pypaInstallPhase
2026-02-01T08:31:28.3727900Z     Running phase: pythonOutputDistPhase
2026-02-01T08:31:28.3728250Z     @nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
2026-02-01T08:31:28.3728510Z     Executing pythonOutputDistPhase
2026-02-01T08:31:28.3728710Z     Finished executing pythonOutputDistPhase
2026-02-01T08:31:28.3728920Z     Running phase: fixupPhase
2026-02-01T08:31:28.3729130Z     @nix { "action": "setPhase", "phase": "fixupPhase" }
2026-02-01T08:31:28.3729710Z     checking for references to /nix/var/nix/builds/nix-3115-1226997380/ in /nix/store/78mgdk1y0x2g5h9ls0gmf3nnyp4d5vfn-python3.13-rocksdict-0.3.29...
2026-02-01T08:31:28.3730420Z     patching script interpreter paths in /nix/store/78mgdk1y0x2g5h9ls0gmf3nnyp4d5vfn-python3.13-rocksdict-0.3.29
2026-02-01T08:31:28.3731080Z     stripping (with command strip and flags -S) in  /nix/store/78mgdk1y0x2g5h9ls0gmf3nnyp4d5vfn-python3.13-rocksdict-0.3.29/lib
2026-02-01T08:31:28.3731860Z     checking for references to /nix/var/nix/builds/nix-3115-1226997380/ in /nix/store/c3n1g45rp2rl94vl8nqnfjm1c5h3s5g8-python3.13-rocksdict-0.3.29-dist...
2026-02-01T08:31:28.3732580Z     patching script interpreter paths in /nix/store/c3n1g45rp2rl94vl8nqnfjm1c5h3s5g8-python3.13-rocksdict-0.3.29-dist
2026-02-01T08:31:28.3733000Z     Executing pythonRemoveTestsDir
2026-02-01T08:31:28.3733200Z     Finished executing pythonRemoveTestsDir
2026-02-01T08:31:28.3733420Z     Running phase: installCheckPhase
2026-02-01T08:31:28.3733670Z     @nix { "action": "setPhase", "phase": "installCheckPhase" }
2026-02-01T08:31:28.3733990Z     no Makefile or custom installCheckPhase, doing nothing
2026-02-01T08:31:28.3734240Z     Running phase: pythonCatchConflictsPhase
2026-02-01T08:31:28.3734530Z     @nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
2026-02-01T08:31:28.3734830Z     Running phase: pythonRemoveBinBytecodePhase
2026-02-01T08:31:28.3735130Z     @nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
2026-02-01T08:31:28.3735410Z     Running phase: pythonImportsCheckPhase
2026-02-01T08:31:28.3735690Z     @nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
2026-02-01T08:31:28.3735950Z     Executing pythonImportsCheckPhase
2026-02-01T08:31:28.3736230Z     Check whether the following modules can be imported: rocksdict
2026-02-01T08:31:28.3736500Z     Running phase: pytestCheckPhase
2026-02-01T08:31:28.3736810Z     @nix { "action": "setPhase", "phase": "pytestCheckPhase" }
2026-02-01T08:31:28.3737040Z     Executing pytestCheckPhase
2026-02-01T08:31:28.3737220Z     pytest flags: -m pytest test
2026-02-01T08:31:28.3737570Z     [1m============================= test session starts ==============================[0m
2026-02-01T08:31:28.3737910Z     platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
2026-02-01T08:31:28.3738430Z     rootdir: /nix/var/nix/builds/nix-3115-1226997380/source
2026-02-01T08:31:28.3738690Z     configfile: pyproject.toml
2026-02-01T08:31:28.3738910Z     [1mcollecting ... [0m[1m
2026-02-01T08:31:28.3739200Z collected 47 items                                                             [0m
2026-02-01T08:31:28.3739470Z     
2026-02-01T08:31:28.3740330Z     test/test_rdict.py [32m.[0m[32m.[0m[32m.[0m/nix/store/h3h3sshkpinf3bhv9j96kiizsgh9rwwn-pytest-check-hook/nix-support/setup-hook: line 23: 14468 Trace/BPT trap: 5          /nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 "${flagsArray[@]}
```

### Additional context

_No response_

### System metadata

IDK

Github action mac with detnix action.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/485878
