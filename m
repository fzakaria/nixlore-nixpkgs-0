From: "Saven7" <Saven7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xyce
Date: Sun, 07 Dec 2025 17:39:48 +0000
Message-ID: <468737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468737
X-GitHub-Login: Saven7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

I included nixpkgs.xyce in environment.SystemPackages and when trying to upgrade to 25.11 it failed.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314960199

### Relevant log output

```console
error: Cannot build '/nix/store/lwzh6cfl4d113zfvgykc9yflw52jsgf0-xyce-7.9.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k8r9xq4am3blrp62kr4y97j6dw5gxrrb-xyce-7.9.0
         /nix/store/yxp9045zxrv8qdpnawmc4mcy0vyfxvp2-xyce-7.9.0-doc
       Last 25 log lines:
       > checking for sys/utsname.h... yes
       > checking for mallinfo... yes
       > checking for getpwuid... yes
       > checking for gethostname... yes
       > checking for getdomainname... yes
       > checking for uname... yes
       > checking for amd_valid in -lamd... yes
       > checking for main in -lteuchoscore... yes
       > configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
       > checking for main in -lteuchoscore... (cached) yes
       > checking for main in -lteuchosremainder... yes
       > checking for main in -lteuchosnumerics... yes
       > checking for main in -lteuchoscomm... yes
       > checking for main in -lteuchosparameterlist... yes
       > checking for trilinos_klu_defaults in -ltrilinosss... yes
       > configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
       > checking for main in -ltriutils... yes
       > configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
       > checking for main in -lepetra... yes
       > configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
       > checking for main in -lepetraext... yes
       > checking for g++ -std=gnu++11 options needed to detect all undeclared functions... none needed
       > checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
       > checking for Teuchos_SerialDenseMatrix.hpp... no
       > configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.
```

### Additional context

_No response_

### System metadata

 - host os: `Linux 6.18.0, NixOS, 25.05 (Warbler), 25.05.20251204.ff06bd3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/02hdlzb9xkjvpl4kdia3snvccdhmm893-source`

### Notify maintainers

@fedeinthemix 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468737
