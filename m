From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coreutils
Date: Sat, 28 Feb 2026 19:45:25 +0000
Message-ID: <495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495290
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I added lutris to my system packages and tried to rebuild.



### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
See https://gist.github.com/chrisheib/000d96438a47e98ab2cf5fbbbaa22ec3

┃ error: Cannot build '/nix/store/xrjgxjdzxkmjzpf2lpshqs29czmvpa75-coreutils-9.10.drv'.
┃        Reason: builder failed with exit code 129.
┃        Output paths:
┃          /nix/store/5rhvc12ys68rp5np6gqplswr2s07a6d6-coreutils-9.10-debug
┃          /nix/store/pbhnn9csff2h2sd4xvc4jly6l2j555z8-coreutils-9.10
┃          /nix/store/smig2fy2wl575pcyrzf4lc8dl0cv4ncw-coreutils-9.10-info
┃        Last 25 log lines:
┃        > PASS: tests/ls/ls-time.sh
┃        > t37.sh: skipped test: very expensive: disabled by default
┃        > t38.sh: skipped test: very expensive: disabled by default
┃        > t39.sh: skipped test: very expensive: disabled by default
┃        > t40.sh: skipped test: very expensive: disabled by default
┃        > SKIP: tests/factor/t39.sh
┃        > SKIP: tests/factor/t38.sh
┃        > SKIP: tests/factor/t37.sh
┃        > SKIP: tests/factor/t40.sh
┃        > PASS: tests/touch/empty-file.sh
┃        > PASS: tests/dd/stats.sh
┃        > PASS: tests/tail/pid.sh
┃        > PASS: tests/misc/usage_vs_getopt.sh
┃        > make[4]: *** Deleting file 'tests/tail/retry.log'
┃        > make[4]: *** Deleting file 'tests/timeout/timeout-large-parameters.log'
┃        > make[4]: *** Deleting file 'tests/timeout/timeout.log'
┃        > make[4]: *** Deleting file 'tests/basenc/bounded-memory.log'
┃        > make[4]: *** Deleting file 'tests/tail/overlay-headers.log'
┃        > make[4]: *** [Makefile:24685: tests/timeout/timeout.log] Hangup
┃        > make[1]: *** [Makefile:24419: check-recursive] Hangup
┃        > make[4]: *** [Makefile:24685: tests/tail/overlay-headers.log] Hangup
┃        > make[3]: *** [Makefile:24668: check-TESTS] Hangup
┃        > make[4]: *** [Makefile:24685: tests/basenc/bounded-memory.log] Hangup
┃        > make[4]: *** [Makefile:24685: tests/timeout/timeout-large-parameters.log] Hangup
┃        > make[4]: *** [Makefile:24685: tests/tail/retry.log] Hangup
```

### Additional context

Full log: See https://gist.github.com/chrisheib/000d96438a47e98ab2cf5fbbbaa22ec3

This might be some kind of timeout problem, as the build crashes at exactly 60 seconds without logging an apparent error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@dasJ @mdaniels5757 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495290
