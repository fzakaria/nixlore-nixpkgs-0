From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnat14
Date: Mon, 08 Dec 2025 21:49:58 +0000
Message-ID: <469109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469109
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix-shell -p gnat14`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/staging-next/gnat14.aarch64-linux

### Relevant log output
```console
these 2 derivations will be built:
  /nix/store/vfdzssj3dgi3514bbmiw907d9b9npj91-gnat-14.3.0.drv
  /nix/store/phjx5pkyz2wad20q1jskd2d6a95km4ra-gnat-wrapper-14.3.0.drv
building '/nix/store/vfdzssj3dgi3514bbmiw907d9b9npj91-gnat-14.3.0.drv'...
Running phase: unpackPhase
...
checking for sys/types.h... checking for sys/stat.h... yes
checking for sys/types.h... checking for grep that handles long lines and -e... /nix/store/5728bdap49nsnk1c8zq96fqsm4b7ihj6-gnugrep-3.12/bin/grep
checking for egrep... yes
/nix/store/5728bdap49nsnk1c8zq96fqsm4b7ihj6-gnugrep-3.12/bin/grep -E
checking for ANSI C header files... yes
checking for stdlib.h... checking for stdlib.h... In file included from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr-default.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr.h:157,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/atomicity.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr_base.h:61,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr.h:53,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/memory:80,
                 from ../../gcc-14.3.0/libcody/cody.hh:24,
                 from ../../gcc-14.3.0/libcody/internal.hh:5,
                 from ../../gcc-14.3.0/libcody/client.cc:6:
/nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/concurrence.h:252:32: error: cannot convert '<brace-enclosed initializer list>' to 'unsigned int' in initialization
  252 |     __gthread_cond_t _M_cond = __GTHREAD_COND_INIT;
      |                                ^~~~~~~~~~~~~~~~~~~
yes
In file included from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr-default.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr.h:157,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/atomicity.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr_base.h:61,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr.h:53,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/memory:80,
                 from ../../gcc-14.3.0/libcody/cody.hh:24,
                 from ../../gcc-14.3.0/libcody/internal.hh:5,
                 from ../../gcc-14.3.0/libcody/netclient.cc:6:
/nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/concurrence.h:252:32: error: cannot convert '<brace-enclosed initializer list>' to 'unsigned int' in initialization
  252 |     __gthread_cond_t _M_cond = __GTHREAD_COND_INIT;
      |                                ^~~~~~~~~~~~~~~~~~~
yes
checking for sys/stat.h... yes
yes
yes
checking for sys/types.h... checking for sys/stat.h... checking for stdlib.h... yes
yes
checking for string.h... checking for sys/stat.h... yes
checking for string.h... In file included from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr-default.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/aarch64-linux-gnu/bits/gthr.h:157,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/atomicity.h:35,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr_base.h:61,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/shared_ptr.h:53,
                 from /nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/memory:80,
                 from ../../gcc-14.3.0/libcody/cody.hh:24,
                 from ../../gcc-14.3.0/libcody/internal.hh:5,
                 from ../../gcc-14.3.0/libcody/buffer.cc:6:
/nix/store/lqi7xrmlzkg777kg5pjm43vdm5abhaax-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/ext/concurrence.h:252:32: error: cannot convert '<brace-enclosed initializer list>' to 'unsigned int' in initialization
  252 |     __gthread_cond_t _M_cond = __GTHREAD_COND_INIT;
      |                                ^~~~~~~~~~~~~~~~~~~
checking for sys/stat.h... yes
yes
yes
checking for string.h... yes
checking for stdlib.h... checking for stdlib.h... yes
yes
checking for stdlib.h... checking for sys/types.h... yes
checking for memory.h... checking for memory.h... make[2]: *** [Makefile:58: netclient.o] Error 1
make[2]: *** Waiting for unfinished jobs....
yes
yes
make[2]: *** [Makefile:58: client.o] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11pre900642.050e09e09111`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dlp81xwnk4dr7f5b51ha9a2j00fjwnrg-nixos/nixos`

### Notify maintainers

I couldn't find the maintainers. Perhaps @wegank ?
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
GitHub: https://github.com/NixOS/nixpkgs/issues/469109
