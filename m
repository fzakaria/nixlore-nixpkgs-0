From: "Alexuty07" <Alexuty07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.textstat
Date: Sun, 26 Jul 2026 07:17:30 +0000
Message-ID: <545866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545866
X-GitHub-Login: Alexuty07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build "github:NixOS/nixpkgs/nixos-unstable-small#python314Packages.textstat"

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338607157

### Relevant log output

```console
From full logs:

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.


        Available configuration options are listed in:
        https://setuptools.pypa.io/en/latest/userguide/declarative_config.html

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://github.com/pypa/setuptools/discussions/5011 for details.
        ********************************************************************************

From build logs:
error: Cannot build '/nix/store/0170x2rfn17fib55jwd4izkpkv50jm6x-python3.14-textstat-0.7.13.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3751k0s6nm9yd1lbdwrp7d9s1i29z3pf-python3.14-textstat-0.7.13
         /nix/store/j7h5anrllc6n0wbxz25m3zhy6m078kj5-python3.14-textstat-0.7.13-dist
       Last 25 log lines:
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/3751k0s6nm9yd1lbdwrp7d9s1i29z3pf-python3.14-textstat-0.7.13
       > checking for references to /build/ in /nix/store/3751k0s6nm9yd1lbdwrp7d9s1i29z3pf-python3.14-textstat-0.7.13...
       > patching script interpreter paths in /nix/store/3751k0s6nm9yd1lbdwrp7d9s1i29z3pf-python3.14-textstat-0.7.13
       > stripping (with command strip and flags -S -p) in  /nix/store/3751k0s6nm9yd1lbdwrp7d9s1i29z3pf-python3.14-textstat-0.7.13/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/j7h5anrllc6n0wbxz25m3zhy6m078kj5-python3.14-textstat-0.7.13-dist
       > checking for references to /build/ in /nix/store/j7h5anrllc6n0wbxz25m3zhy6m078kj5-python3.14-textstat-0.7.13-dist...
       > patching script interpreter paths in /nix/store/j7h5anrllc6n0wbxz25m3zhy6m078kj5-python3.14-textstat-0.7.13-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > setting known thread variables to default: 1
       >  OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: textstat
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > The 'textstat' derivation has version '0.7.13' but .dist-info/METADATA specifies version '0.7.12'.
       > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
       > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260718.8d704de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p35byz1yb422mqpxm791xaka98fc405q-source`

### Notify maintainers

@Aleksanaa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545866
