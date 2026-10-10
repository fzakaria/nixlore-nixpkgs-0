From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: picard
Date: Sat, 10 Oct 2026 09:51:02 +0000
Message-ID: <572435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572435
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix build nixpkgs/nixpkgs-unstable#picard` on aarch64-darwin machine.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/348482675

### Relevant log output

```console
error: Cannot build '/nix/store/57c52vrxfm50w0vhzabqcvqfhrfrj0vz-picard-3.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2xmnw257zvcz37isajvdjsqwdsbfbl9p-picard-3.0-dist
         /nix/store/xs28y0pd70fjknl8wdn9qq8z9vahwk9s-picard-3.0
       Last 25 log lines:
       > adding 'picard/util/mbserver/submission.py'
       > adding 'picard/webservice/__init__.py'
       > adding 'picard/webservice/ratecontrol.py'
       > adding 'picard/webservice/utils.py'
       > adding 'picard/webservice/api_helpers/__init__.py'
       > adding 'picard/webservice/api_helpers/acoustid.py'
       > adding 'picard/webservice/api_helpers/apihelper.py'
       > adding 'picard/webservice/api_helpers/listenbrainz.py'
       > adding 'picard/webservice/api_helpers/musicbrainz.py'
       > adding 'picard-3.0.data/scripts/picard'
       > adding 'picard-3.0.dist-info/licenses/AUTHORS.txt'
       > adding 'picard-3.0.dist-info/licenses/COPYING.txt'
       > adding 'picard-3.0.dist-info/METADATA'
       > adding 'picard-3.0.dist-info/WHEEL'
       > adding 'picard-3.0.dist-info/entry_points.txt'
       > adding 'picard-3.0.dist-info/top_level.txt'
       > adding 'picard-3.0.dist-info/RECORD'
       > removing build/bdist.macosx-14.0-arm64/wheel
       > Successfully built picard-3.0-cp314-cp314-macosx_14_0_arm64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for picard-3.0-cp314-cp314-macosx_14_0_arm64.whl
       >   - pyobjc-framework-mediaplayer not installed
       For full logs, run:
         nix log /nix/store/57c52vrxfm50w0vhzabqcvqfhrfrj0vz-picard-3.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/j6rcqixqgga93i5h9imw50l1xaqx0pn0-source`

### Notify maintainers

@doronbehar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572435
