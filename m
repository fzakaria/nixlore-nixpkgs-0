From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plotly-chart-card
Date: Sat, 03 Jan 2026 10:03:16 +0000
Message-ID: <476545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476545
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build plotly-chart-card

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318033875

### Relevant log output
```console
error: Cannot build '/nix/store/2z8lw5wngrv57pc6y1apv6q1rksac2k1-plotly-graph-card-3.3.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/krgwgvfm91113a7x36qs4gn9fvlwvfpk-plotly-graph-card-3.3.5
       Last 25 log lines:
       > npm error
       > npm error Usage:
       > npm error npm ci
       > npm error
       > npm error Options:
       > npm error [--install-strategy <hoisted|nested|shallow|linked>] [--legacy-bundling]
       > npm error [--global-style] [--omit <dev|optional|peer> [--omit <dev|optional|peer> ...]]
       > npm error [--include <prod|dev|optional|peer> [--include <prod|dev|optional|peer> ...]]
       > npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
       > npm error [--no-bin-links] [--no-fund] [--dry-run]
       > npm error [-w|--workspace <workspace-name> [-w|--workspace <workspace-name> ...]]
       > npm error [--workspaces] [--include-workspace-root] [--install-links]
       > npm error
       > npm error aliases: clean-install, ic, install-clean, isntall-clean
       > npm error
       > npm error Run "npm help ci" for more info
       > npm error A complete log of this run can be found in: /build/cache/_logs/2026-01-03T09_59_52_270Z-debug-0.log
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
```
### Additional context

Similar error to https://github.com/NixOS/nixpkgs/issues/475882 and https://github.com/NixOS/nixpkgs/issues/476071

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@rjpearce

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476545
