From: "WolframCrem" <WolframCrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snapraid
Date: Wed, 01 Apr 2026 20:02:46 +0000
Message-ID: <505793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505793
X-GitHub-Login: WolframCrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

the latest snapraid 14.0 (and maybe: 14.1) won't complete the build checks in github.
- https://github.com/NixOS/nixpkgs/runs/69157431580
- 

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> WARNING! Without a working disk3 disk, it isn't possible to continue.
       > Error reading file 'bench/disk5/MOVE5' at offset 0 for size 1024. Invalid argument.
       > WARNING! Without a working disk5 disk, it isn't possible to continue.
       > Stopping to allow recovery. Try with 'snapraid check -f /MOVE5'
       > Stopping to allow recovery. Try with 'snapraid check -f /a/+-p'
       > make[1]: *** [Makefile:1500: check-local] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:1092: check-am] Error 2
       For full logs, run:
         nix log /nix/store/ky25l89g7kqmq5fyq8rg6igk3milawmm-snapraid-14.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260304.fabb8c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505793
