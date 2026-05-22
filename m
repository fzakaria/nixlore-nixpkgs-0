From: "gabehowe" <gabehowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.jedi-language-server
Date: Fri, 22 May 2026 19:28:10 +0000
Message-ID: <523129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523129
X-GitHub-Login: gabehowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

unstable

### Steps to reproduce

update to latest nixpkgs
build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329637401#tabs-summary

### Relevant log output
```console
error: Cannot build '/nix/store/j13zdrx7cyj8pn31fy9ij3r74i5msagw-python3.13-jedi-language-server-0.46.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5cc3k0dssb93smqi2pv9pr9iv0mjqhd7-python3.13-jedi-language-server-0.46.0-dist
         /nix/store/nvfaxms8ifcnajsa3jpknlxzj80pa5lr-python3.13-jedi-language-server-0.46.0
       Last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/cwc1aczx969qydx4gasi6chp0a0sf7z3-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_initialization_options.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built jedi_language_server-0.46.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for jedi_language_server-0.46.0-py3-none-any.whl
       >   - jedi<0.20,>=0.19.2 not satisfied by version 0.20.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.8, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523129
