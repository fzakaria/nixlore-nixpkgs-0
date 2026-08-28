From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stirling-pdf
Date: Fri, 28 Aug 2026 07:06:13 +0000
Message-ID: <557273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557273
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Update to latest unstable `nixpkgs` and rebuild.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/8qq68xq2wvjcxvvmngqv9sf3pdz0p7w2-stirling-pdf-2.14.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/y0f9zvn9p16ivk20a5l93rr1l6jxq4y9-stirling-pdf-2.14.3
       Last 25 log lines:
       >     java.security.cert.CertificateExpiredException at PdfSigningServiceImplTest.java:144
       >
       > 3585 tests completed, 15 failed, 2 skipped
       >
       > > Task :stirling-pdf:test FAILED
       >
       > [Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html
       >
       > FAILURE: Build failed with an exception.
       >
       > * What went wrong:
       > Execution failed for task ':stirling-pdf:test'.
       > > There were failing tests. See the report at: file:///build/source/app/core/build/reports/tests/test/index.html
       >
       > * Try:
       > > Run with --scan to get full insights.
       >
       > Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
       >
       > BUILD FAILED in 1m 58s
       > 23 actionable tasks: 14 executed, 9 up-to-date
       For full logs, run:
         nix log /nix/store/8qq68xq2wvjcxvvmngqv9sf3pdz0p7w2-stirling-pdf-2.14.3.drv
error: Cannot build '/nix/store/szp8hjyq3h6s5pvfapilga414x4mrhb0-unit-stirling-pdf.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/25naxipsz2vz9py3qai1hvjhclr7r2ag-unit-stirling-pdf.service
error: Cannot build '/nix/store/3vszdbqavyipl09ccqvxlvzsmmj6a9cb-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fvhnicb836wp8zi8q5cplbfc880mbs65-system-units
error: Cannot build '/nix/store/bc69hkkd8d7s3q9prns3x1yb3ggcgxk5-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jzkr5gc4d479s4b0rmwnxcfy305bgd8p-etc
error: Cannot build '/nix/store/xiv6z0zpn25pral8pix9gdik298s0mhx-nixos-system-homer-26.11.20260826.9fbb54b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p7x94f6wcxfm79c02ch4y202h5x2s8i4-nixos-system-homer-26.11.20260826.9fbb54b
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.11 (Zokor), 26.11.20260804.e72e4f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ysmvzxkvfyzjix8llqsvjiwnhfl5kpyf-source`

### Notify maintainers

@TomaSajt @staticdev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557273
