From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/traccar: Fails to start due to Read-only file system
Date: Thu, 28 Aug 2025 07:11:52 +0000
Message-ID: <437817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437817
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Traccar tries to write to a directory that is read-only

### Steps to reproduce

services.traccar.enable and start the service

### Expected behaviour

Traccar starts

### Screenshots

_No response_

### Relevant log output
```console
ERROR: Main method error - /nix/store/dxl6vlj9vwsj4ckzf44sn4hkblcysjds-traccar-6.9.0/./override: Read-only file system - FileSystemException (... < WebServer:140 < *:95 < MainModule:202 < <gener:-1 < *:-1 < ... < Main:125 < ...)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

@frederictobiasc

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437817
