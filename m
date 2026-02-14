From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar with `udevSupport = false`
Date: Sat, 14 Feb 2026 14:31:32 +0000
Message-ID: <490403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490403
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build `pkgs.waybar.override { udevSupport = false; }`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: waybar.p/src_modules_battery.cpp.o: undefined reference to symbol 'udev_monitor_unref@@LIBUDEV_183'
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/j03k2ixa399jyadfkgcjvsl1sid6yli6-systemd-minimal-libs-258.3/lib/libudev.so.1: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260213.2c4dbe7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/r1za54cc3jinak35009kjlbffc1hdfca-source`

### Notify maintainers

@FlorianFranzen
@lovesegfault
@minijackson
@rodrgz
@Synthetica9
@khaneliman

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490403
