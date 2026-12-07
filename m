From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysdig: fails to build on nixos-26.11 / linux 6.18.66
Date: Mon, 07 Dec 2026 08:13:49 +0000
Message-ID: <598653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598653
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

```
error: Cannot build '/nix/store/pd2gw41di8i98vrd3dyl7gyadd1ng30j-linux-6.18.66-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/ca9z4i14087vmps6872kr578pir6k7j2-linux-6.18.66-modules
       Last 3 log lines:
       > created 16 symlinks in user environment
       > kernel version is 6.18.66
       > cat: updates/scap.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/pd2gw41di8i98vrd3dyl7gyadd1ng30j-linux-6.18.66-modules.drv
```

### Steps to reproduce

programs.sysdig.enable = true; causes the failure. Removing that lets nixos-rebuild finish.

### Minimal reproducer

```nix

```

### Expected behaviour

I expect sysdig to be enabled and work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cskvbv5sck79bz13cv6r548g5sbrfsll-yz0i776xhxf4b7q61jwh4al5fllcx4g4-source`


### Notify maintainers

Without maintainers? raskin is listed in metadata, but github doesn't seem to recognize @raskin

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598653
