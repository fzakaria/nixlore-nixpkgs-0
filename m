From: "Vesper-Works" <Vesper-Works@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvdstyler
Date: Wed, 15 Jul 2026 18:14:11 +0000
Message-ID: <542317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542317
X-GitHub-Login: Vesper-Works
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Simply nix-shell -p dvdstyler

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337491035

### Relevant log output

```console
error: Cannot build '/nix/store/vi0ljzg5ypp3b1g0chpk5vl8gmfbx4l6-dvdisaster-0.79.10-pl6.drv'.
       Reason: builder failed with exit code 6.
       Output paths:
         /nix/store/s6wb24l3gk2jcjd6dl53fgljc1fhp4jq-dvdisaster-0.79.10-pl6
       Last 25 log lines:
       > [✓] RS03i - Verify tests - image with missing ecc header (4) - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Reading tests (linear) - reading with missing iso header, exhaustive - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Reading tests (linear) - reading with missing ecc header, not exhaustive - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Reading tests (linear) - reading with missing ecc header, exhaustive - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Verify tests - image with 170 roots, no ecc header (2) - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Verify tests - image with 170 roots, no ecc header - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS03i - Verify tests - image with 170 roots, no ecc header, padding - GOOD
       > common.bash: line 146: flock: command not found
       > [✓] RS02 - Fixing tests - large image with missing sectors - GOOD
       >
       > *** WARNING: 0 test(s) failed while the temp filesystem was full:
       > *** These failures are likely caused by out-of-space, not actual bugs.
       > *** Try re-running with a lower MAX_JOBS (current: 16), e.g.:
       > ***   MAX_JOBS=1 ./rs02.bash
       >
       > rs02.bash: 3 test(s) failed
       > rs03i.bash: 3 test(s) failed
       >
       > Failed 6 tests total
       For full logs, run:
         nix log /nix/store/vi0ljzg5ypp3b1g0chpk5vl8gmfbx4l6-dvdisaster-0.79.10-pl6.drv
error: Cannot build '/nix/store/l3y3kzl75pn2jabbg87s02hrfygf1s3r-dvdstyler-3.3b4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l1xm5fa6kb5nfr91j2i6j5qnpsfcm4sm-dvdstyler-3.3b4
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`

### Notify maintainers

@matteo-pacini 

---
Sorry if this is incorrect but I believe you maintain the package that this program is dependent on and is failing to build.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542317
