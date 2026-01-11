From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-extract-msg
Date: Sun, 11 Jan 2026 21:47:13 +0000
Message-ID: <479160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479160
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

`services.open-webui.enable = true;`

This is a mirror of https://github.com/nixos/nixpkgs/issues/475942 in 25.11. It was already fixed in unstable.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Repacking wheel as ./extract_msg-0.55.0-py3-none-any.whl...OK
copying path '/nix/store/k0wlrdn46ivl7cwmy1dddw8n3m62zw3l-plasma-activities-6.5.4' from 'https://cache.nixos.org'...
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for extract_msg-0.55.0-py3-none-any.whl
copying path '/nix/store/0qncasyi4d66bk9rsnz584qsmxrlgk5v-kconfigwidgets-6.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v31k55nwdzk98b4dri2djlnvwkwmkh1y-kde-gtk-config-6.5.4' from 'https://cache.nixos.org'...
  - beautifulsoup4<4.14,>=4.11.1 not satisfied by version 4.14.3
building '/nix/store/jbzf67jda48x64hly2ycd45v460xhdkk-config.php.drv'...
error: Cannot build '/nix/store/lxnspjamb9wbag9h5sacaqml2a31k5ns-python3.13-extract-msg-0.55.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9l0ri2nmfbr2yiba3mksa636mgaziag2-python3.13-extract-msg-0.55.0
         /nix/store/qlj48ijzh54hdw49h52w1r4ssh11d506-python3.13-extract-msg-0.55.0-dist
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.05 (Warbler), 25.05.813814.ac62194c3917`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/vxz0kx0crh7k4mp2zcrjihb8myj4a9h2-nixos-25.11/nixos`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479160
