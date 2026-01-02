From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-containers: eval fails with `attribute 'initialRamdisk' missing`
Date: Fri, 02 Jan 2026 17:15:05 +0000
Message-ID: <476303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476303
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

See https://github.com/NixOS/nixpkgs/pull/473282/files#r2658089305.

### Steps to reproduce

Checkout current master, run `nix-build -A nixosTests.containers-ip`.

### Expected behaviour

Test(s) should pass.

### Screenshots

_No response_

### Relevant log output

```console
       error: attribute 'initialRamdisk' missing
       at /home/pwy/x/nixpkgs/nixos/modules/tasks/auto-upgrade.nix:226:11:
          225|         autoUpgrade.rebootTriggers = [
          226|           config.system.build.initialRamdisk
             |           ^
          227|           config.system.build.kernel
```

### Additional context

_No response_

### System metadata

Not important here.

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476303
