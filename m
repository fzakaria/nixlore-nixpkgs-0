From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: readability-cli
Date: Fri, 02 Jan 2026 07:37:46 +0000
Message-ID: <476154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476154
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
nix-build -A readability-cli
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318177059

### Relevant log output
```console
error: Cannot build '/nix/store/n5a6h9lrrck9hjgcxkqyhhh1n40m0fyv-readability-cli-2.4.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jh6sqyaj04x1pvz2mrp61bmqbnccg0l3-readability-cli-2.4.5
       Last 25 log lines:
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
       > npm error Log files were not written due to an error writing to the directory: /nix/store/1wmaia21vwzs0paz5xq1dm6ybklca8mw-readability-cli-2.4.5-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         nix log /nix/store/n5a6h9lrrck9hjgcxkqyhhh1n40m0fyv-readability-cli-2.4.5.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/s1gb3k0sa7q6cal9va8z9anvywrb0p6m-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476154
