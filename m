From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 05:20:04 +0000
Message-ID: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build the src attribute

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/3q34cv7bpapwn2ncc3l1hi5yjbymjh1a-maven-deps-certificate-ripper-jar-2.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wlbj5njnqb7y0syn69y7hg4wl4v7br49-maven-deps-certificate-ripper-jar-2.4.1
       Last 25 log lines:
       > [ERROR]   FileExportShould>BaseTest.setupCertificateRipper:59 ? Server java.net.BindException: Address already in use
       > [ERROR]   JksExportCommandShould>BaseTest.setupCertificateRipper:59 ? Server java.net.BindException: Address already in use
       > [ERROR]   PemExportCommandShould>BaseTest.setupCertificateRipper:59 ? Server java.net.BindException: Address already in use
       > [ERROR]   Pkcs12ExportCommandShould>BaseTest.setupCertificateRipper:59 ? Server java.net.BindException: Address already in use
       > [INFO]
       > [ERROR] Tests run: 6, Failures: 0, Errors: 6, Skipped: 0
       > [INFO]
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  18.825 s
       > [INFO] Finished at: 2025-12-30T05:16:04Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.5.2:test (default-test) on project certificate-ripper:
       > [ERROR]
       > [ERROR] See /build/source/target/surefire-reports for the individual test results.
       > [ERROR] See dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       >
       For full logs, run:
         nix log /nix/store/3q34cv7bpapwn2ncc3l1hi5yjbymjh1a-maven-deps-certificate-ripper-jar-2.4.1.drv
error: Cannot build '/nix/store/hlsvavddzh3dh0qih0c5mnhfad2g0ik8-certificate-ripper-jar-2.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1hvxp78giksza8ndwsy2m0ckbsslydjb-certificate-ripper-jar-2.4.1
error: Build failed due to failed dependency
```

### Additional context

more full logs: https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/certificate-ripper.src.log

### System metadata

✦ ❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251204.4c25e2d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `not found`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475225
