From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: digital
Date: Thu, 05 Nov 2026 10:20:28 +0000
Message-ID: <583554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583554
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Try to build digital

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Can't use the search because hydra returns 500

### Relevant log output

```console
[INFO] 
[INFO] Results:
[INFO] 
[ERROR] Errors: 
[ERROR]   DocuTest.testDocu:327->writeXML:118->writeSVG:174 » NoClassDefFound Could not ...
[ERROR]   SVGExportTest.testSVGExportInOut:32->export:21 » NoClassDefFound Could not ini...
[ERROR]   SVGExportTest.testSVGExportInOutMath:46->export:21 » NoClassDefFound Could not...
[ERROR]   SVGExportTest.testSVGExportShapePins:59->export:21 » NoClassDefFound Could not...
[ERROR]   SVGExportTest.testSVGExportShapePinsMath:72->export:21 » NoClassDefFound Could...
[ERROR]   TestCaseDescription.testData:54 » UnsatisfiedLink no fontmanager in system lib...
[ERROR]   TestExport.testPNGExport:40->export:26 » NoClassDefFound Could not initialize ...
[ERROR]   TestExport.testSVGExport:32->export:26 » NoClassDefFound Could not initialize ...
[ERROR]   TestSelect.testSelect:23 » NoClassDefFound Could not initialize class sun.font...
[ERROR]   TestShapes.testShapes:29->useShapes:47 » NoClassDefFound Could not initialize ...
[ERROR]   TestShapes.testShapesIEEE:33->useShapes:47 » NoClassDefFound Could not initial...
[INFO] 
[ERROR] Tests run: 820, Failures: 0, Errors: 11, Skipped: 0
[INFO] 
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  39.367 s
[INFO] Finished at: 2026-11-05T10:16:34Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M1:test (default-test) on project digital: There are test failures.
[ERROR] 
[ERROR] Please refer to /build/source/target/surefire-reports for the individual test results.
[ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
[ERROR] -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4`
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux, wasm32-wasip1, wasm64-wasip1, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lexi/.config/nix/nix.conf:/nix/store/rpg2n8zy6jhrm5a0ndvz1ajcf5i0752s-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lexi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lexi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lexi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ly75bn9mz0sbg20wxknj094b7709fq5p-lix-2.95.4/share
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@Dettorer @MiniHarinn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583554
