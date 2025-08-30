From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: floorp-unwrapped
Date: Sat, 30 Aug 2025 02:45:58 +0000
Message-ID: <438494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438494
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

attempt to build floorp on aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306042522

### Relevant log output

```console
error: builder for '/nix/store/qs335wls5v2n4lcp1176qvg5fw6xyiby-floorp-unwrapped-11.30.0.drv' failed with exit code 2;
       last 30 log lines:
       ...
       > make[3]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/media/libaom'
       > make[2]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir'
       > make[1]: *** [/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/config/recurse.mk:34: compile] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir'
       > make: *** [/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/config/rules.mk:361: default] Error 2
```

### Additional context

Had to truncate the log, because it was too long

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`

### Notify maintainers


@christoph-heiss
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
GitHub: https://github.com/NixOS/nixpkgs/issues/438494
