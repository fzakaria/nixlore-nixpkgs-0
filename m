From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustdesk-flutter
Date: Mon, 09 Nov 2026 13:31:22 +0000
Message-ID: <585458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585458
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the package

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352698643

### Relevant log output
```console
<snip>
  HINT: you may need to install a package such as libsodium, libsodium-dev or libsodium-devel.


  You can try fixing this by installing pkg-config:

      # On Ubuntu
      sudo apt install pkg-config
      # On Arch Linux
      sudo pacman -S pkgconf
      # On Fedora
      sudo dnf install pkgconf-pkg-config


  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
### Additional context

This is because we are devendoring Rust dependencies, see https://github.com/NixOS/nixpkgs/pull/537108

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261025.669dfb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/yxz9zlfzj9yanrlkk4i1crs1qvq6fl2n-source`

### Notify maintainers

@dasJ @helsinki-Jo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585458
