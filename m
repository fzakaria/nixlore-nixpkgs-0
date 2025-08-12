From: "Commander07" <Commander07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bolt-launcher
Date: Tue, 12 Aug 2025 20:54:52 +0000
Message-ID: <433201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433201
X-GitHub-Login: Commander07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build bolt-launcher

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/bq83766lndxhbi2slsh9wl2b3wsn4zww-source.drv':
         specified: sha256-RTLlNB6eiesXZayC69hpnXQsAgmPuaJTC+18Q6KzAP0=
            got:    sha256-0ROwETpIa0j7gRhvLMFI9Sz2HEsAuUkQGg0jZef6o/g=
```

### Additional context

Hash causing the issue: https://github.com/NixOS/nixpkgs/blob/372d9eeeafa5b15913201e2b92e8e539ac7c64d1/pkgs/by-name/bo/bolt-launcher/package.nix#L48
Commit updating both version and hash: https://github.com/NixOS/nixpkgs/commit/b8ff62868b1baa365417f18e6b384299370ff2f1

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250730.e44b8dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/q2hbkyvd9ikks0wprx53piwvk7mngg41-source`

### Notify maintainers

@nezia1 
@JasperSurmont 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433201
