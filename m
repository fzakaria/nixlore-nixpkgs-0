From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: crush
Date: Fri, 12 Dec 2025 05:30:16 +0000
Message-ID: <470068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470068
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

attempt to build as of 677fbe97984e7af3175b6c121f3c39ee5c8d62c9:

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/5ipddpcxzgnmryjbdcxdb9vqg8nq3w8q-user-units.drv'...
ok      github.com/charmbracelet/crush/internal/cmd     0.026s
ok      github.com/charmbracelet/crush/internal/config  0.027s
ok      github.com/charmbracelet/crush/internal/csync   0.018s
ok      github.com/charmbracelet/crush/internal/env     0.005s
ok      github.com/charmbracelet/crush/internal/fsext   0.029s
ok      github.com/charmbracelet/crush/internal/home    0.005s
ok      github.com/charmbracelet/crush/internal/log     0.006s
ok      github.com/charmbracelet/crush/internal/lsp     0.009s
ok      github.com/charmbracelet/crush/internal/permission      0.007s
--- FAIL: TestBackgroundShellManager_List (0.00s)
    background_test.go:206: expected to find shell 004 in list
FAIL
FAIL    github.com/charmbracelet/crush/internal/shell   0.115s
FAIL
error: Cannot build '/nix/store/vr0wqqv8w0yar6swmd406zq4yjbwhzc8-crush-0.20.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8gnx0l8js57v89n24zn92p8m7iq452yz-crush-0.20.1
error: Cannot build '/nix/store/qm4637lhypd8bwprjz74flw6nqpx4lvk-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/372za52hhd2sch437n3nm949fzam6p1x-home-manager-path
error: Cannot build '/nix/store/vi1qbci085nsqp0yc4ah40b20bpaa6b0-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k9xk9garzdh38qixavyxcn0vyk1dccwv-home-manager-generation
error: Cannot build '/nix/store/nwdv7mgmcnqfncwmy3gj8q7ai2zh21rv-unit-home-manager-skainswo.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r3fc2c6y0pbkmhj1ni87idpsxrwh583m-unit-home-manager-skainswo.service
error: Cannot build '/nix/store/archswlbx11nwdjw92mxqx7kz1lbazq8-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gc5fnzqdffmda31sq4lhf8jcj9cgzbqi-system-units
error: Cannot build '/nix/store/3pf100m8wg0khv2wahb4ga4n3gvylkqs-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l7npklcdx0iifd3gqm6609rqbixxi6vc-etc
error: Cannot build '/nix/store/i4i1j6yxjngk63i5cbs89m556wsxfikb-nixos-system-tropical-turnip-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nb456nzji3dwax8cxwhmiil400pn117m-nixos-system-tropical-turnip-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.811497.33c6dca0c0cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`

### Notify maintainers

@x123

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470068
