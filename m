From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swagger-cli
Date: Sat, 03 Jan 2026 21:18:25 +0000
Message-ID: <476709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476709
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#swagger-cli

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
 nix build .#swagger-cli
error: Cannot build '/nix/store/jvlbfp8cvwmkr2xmr1yr1nghf7drhl3m-swagger-cli-4.0.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/r2569db42ig6ri55z403q4gkcj56vhyr-swagger-cli-4.0.4
       Last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
       > npm warn Unknown env config "platform". This will stop working in the next major version of npm.
       > npm warn Unknown env config "arch". This will stop working in the next major version of npm.
       >
       > > @apidevtools/swagger-cli@4.0.4 bump
       > > bump --tag --push --all
       >
       > ? 
       > The current version in package.json is 4.0.4
       > How would you like to bump it? (Use arrow keys)
       >   major (5.0.0)
       >   minor (4.1.0)
       > ❯ patch (4.0.5)
       >   pre-release major (5.0.0-beta.1)
       >   pre-release minor (4.1.0-beta.1)
       >   pre-release patch (4.0.5-beta.1)
       >   pre-release (4.0.5-beta.1)
       >   ──────────────
       >   leave as-is (4.0.4)
       >   custom... readline was closed
       > 
       For full logs, run:
         nix log /nix/store/jvlbfp8cvwmkr2xmr1yr1nghf7drhl3m-swagger-cli-4.0.4.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.e77214d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/yjvrn1vnnjz1lkpmifxjli4v14i9zlyh-source`

### Notify maintainers

@dit7ya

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476709
