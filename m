From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hydra
Date: Fri, 02 Jan 2026 16:27:59 +0000
Message-ID: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

checkout master and try to build `hydra`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317037234

### Relevant log output
```console
The following jobs failed:
+------------------------+------------------------+------------------------+
| Job ID                 | Test File              | Subtests               |
+------------------------+------------------------+------------------------+
| 7436EB76-E3E5-11F0-A27 | evaluator/evaluate-fla | Flake using `hydraJobs |
| 2-858B4B7138CF         | ke.t                   | `                      |
+------------------------+------------------------+------------------------+

                                   Yath Result Summary
-----------------------------------------------------------------------------------------
     Fail Count: 1
     File Count: 98
Assertion Count: 1513
      Wall Time: 23.46 seconds
       CPU Time: 374.38 seconds (usr: 0.59s | sys: 0.11s | cusr: 259.75s | csys: 113.93s)
      CPU Usage: 1595%
    -->  Result: FAILED  <--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (24)
yath exited with 256



Summary of Failures:

1/2 perlcritic FAIL            5.79s   exit status 2
2/2 testsuite  FAIL           23.80s   (exit status 255 or signal 127 SIGinvalid)

Ok:                0   
Fail:              2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251210.7c1c60d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(wogan): `""`
 - nixpkgs: `/nix/store/8ja36nj034887hxhr0wgz7rb589qlb50-source`

### Notify maintainers

@Mindavi @dasJ @Conni2461 @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476278
