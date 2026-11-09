From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dwarfs-0.15.8
Date: Mon, 09 Nov 2026 11:59:04 +0000
Message-ID: <585413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585413
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build .#dwarfs

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352578716

### Relevant log output

```console
3670/3670 Test #3244: mkdwarfs_test.change_block_size
99% tests passed, 6 tests failed out of 3670

Total Test time (real) =  17.61 sec

The following tests did not run:
	3407 - dwarfs/dwarfsextract_sparse_test.extract_sparse_files/(xar, false) (Skipped)
	3408 - dwarfs/dwarfsextract_sparse_test.extract_sparse_files/(xar, true) (Skipped)
	3492 - dwarfs/manpage_test.manpage/(dwarfs2, standalone) (Skipped)
	3636 - dwarfs/manpage_test.manpage/(dwarfs2, standalone).iolayer-read (Skipped)
	3651 - dwarfs/manpage_test.manpage/(dwarfs2, standalone).iolayer-map-size (Skipped)

The following tests FAILED:
	3339 - dwarfs/dwarfsextract_format_test.basic/(pwb, false) (Subprocess aborted)
	3340 - dwarfs/dwarfsextract_format_test.basic/(pwb, true) (Subprocess aborted)
	3341 - dwarfs/dwarfsextract_format_test.basic/(raw, false) (Subprocess aborted)
	3342 - dwarfs/dwarfsextract_format_test.basic/(raw, true) (Subprocess aborted)
	3357 - dwarfs/dwarfsextract_format_test.basic/(xar, false) (Subprocess aborted)
	3358 - dwarfs/dwarfsextract_format_test.basic/(xar, true) (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.62, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`



### Notify maintainers

@luftmensch-luftmensch 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585413
