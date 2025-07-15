From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pgvector
Date: Tue, 15 Jul 2025 03:31:24 +0000
Message-ID: <425285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425285
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Using `nixos-unstable-small` branch:

`nix build .#python3Packages.pgvector`


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302697766

### Relevant log output

```console
error: builder for '/nix/store/cxbmgvcb8zl86w9x9pnlh7xxpng8v65l-python3.13-pgvector-0.4.1.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1
       > checking for references to /build/ in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1...
       > patching script interpreter paths in /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1
       > stripping (with command strip and flags -S -p) in  /nix/store/vzgkb4cilwgar7sh6nhfqxznfr7v5i9k-python3.13-pgvector-0.4.1/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist
       > checking for references to /build/ in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist...
       > patching script interpreter paths in /nix/store/if193f28j7c8kh3gpnb7c1nv8wqnwvbr-python3.13-pgvector-0.4.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pgvector
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > /nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
       > initdb not found. Did you add postgresql to the nativeCheckInputs?
       For full logs, run:
         nix log /nix/store/cxbmgvcb8zl86w9x9pnlh7xxpng8v65l-python3.13-pgvector-0.4.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250712.e40e235`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nslpfmb5zlpn3cib9sf9cjkvvdsvnw8m-source`

### Notify maintainers

@natsukium 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425285
