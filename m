From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-manual
Date: Thu, 12 Feb 2026 23:32:21 +0000
Message-ID: <489956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489956
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. `nix flake update` for nixpkgs 6c5e707c6b5339359a9a9e215c5e66d6d802fd7a
2. `nixos-rebuild build --log-format bar-with-logs --flake $MY_NIXOS_CONFIG_DIR`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321691511

### Relevant log output
```console
linux-manual> Traceback (most recent call last):
linux-manual>   File "/build/linux-6.19/scripts/kernel-doc", line 339, in <module>
linux-manual>     main()
linux-manual>     ~~~~^^
linux-manual>   File "/build/linux-6.19/scripts/kernel-doc", line 318, in main
linux-manual>     print(msg)
linux-manual>     ~~~~~^^^^^
linux-manual> BrokenPipeError: [Errno 32] Broken pipe
linux-manual> Traceback (most recent call last):
linux-manual>   File "/build/linux-6.19/scripts/kernel-doc", line 339, in <module>
linux-manual>     main()
linux-manual>     ~~~~^^
linux-manual>   File "/build/linux-6.19/scripts/kernel-doc", line 318, in main
linux-manual>     print(msg)
linux-manual>     ~~~~~^^^^^
linux-manual> BrokenPipeError: [Errno 32] Broken pipe
error: Cannot build '/nix/store/kx92yr92fb5pkfh8g77pkh951swjq56d-linux-manual-6.19.drv'.
       Reason: builder failed with exit code 123.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 25.11 (Xantusia), 25.11.20260209.2db38e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xjfwvxs11yk0czdflmrn1adws3fzx4a1-source`

### Notify maintainers

@illdefined

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489956
