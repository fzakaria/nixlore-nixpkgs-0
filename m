From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: resticprofile
Date: Mon, 23 Mar 2026 19:35:24 +0000
Message-ID: <502783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502783
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#resticprofile

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324324798

### Relevant log output

```console
┏━ 1 Errors:
┃ error: Cannot build '/nix/store/y3a6bvfm81kx8d8z3ikrkv78q939yr05-resticprofile-0.31.0.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/xby1sagdpyhax6xfmkxl8m4g2fzd6zw0-resticprofile-0.31.0
┃        Last 25 log lines:
┃        > FAIL	github.com/creativeprojects/resticprofile/schtasks [setup failed]
┃        > FAIL
┃        > ok  	github.com/creativeprojects/resticprofile/shell	1.141s
┃        > ok  	github.com/creativeprojects/resticprofile/systemd	0.009s
┃        > ok  	github.com/creativeprojects/resticprofile/term	0.003s
┃        > ok  	github.com/creativeprojects/resticprofile/util	0.010s
┃        > ok  	github.com/creativeprojects/resticprofile/util/collect	0.002s
┃        > --- FAIL: TestDurationDecoder (0.00s)
┃        >     --- FAIL: TestDurationDecoder/5 (0.00s)
┃        >         duration_test.go:70:
┃        >             	Error Trace:	/build/source/util/maybe/duration_test.go:70
┃        >             	Error:      	Not equal:
┃        >             	            	expected: *errors.errorString(&errors.errorString{s:"time: invalid duration \"ns\""})
┃        >             	            	actual  : *time.parseDurationError(&time.parseDurationError{message:"invalid duration", …
┃        >             	Test:       	TestDurationDecoder/5
┃        >     --- FAIL: TestDurationDecoder/6 (0.00s)
┃        >         duration_test.go:70:
┃        >             	Error Trace:	/build/source/util/maybe/duration_test.go:70
┃        >             	Error:      	Not equal:
┃        >             	            	expected: *errors.errorString(&errors.errorString{s:"time: invalid duration \"invalid\""…
┃        >             	            	actual  : *time.parseDurationError(&time.parseDurationError{message:"invalid duration", …
┃        >             	Test:       	TestDurationDecoder/6
┃        > FAIL
┃        > FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.003s
┃        > FAIL
┃        For full logs, run:
┃          nix log /nix/store/y3a6bvfm81kx8d8z3ikrkv78q939yr05-resticprofile-0.31.0.drv
┣━ Dependency Graph:
┃ ⏵ resticprofile-0.31.0 (checkPhase) ⏱ 1m2s
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 0 │ ⚠ Exited with 1 errors reported by nix at 15:31:45 after 1m49s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@tomasajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502783
