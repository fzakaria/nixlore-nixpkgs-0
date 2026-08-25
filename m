From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snapraid: Cannot find smartctl
Date: Tue, 25 Aug 2026 19:29:21 +0000
Message-ID: <556499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556499
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When running `sudo snapraid smart` with smartmontools installed the following error is given: `Cannot find smartct`

Verified against latest unstable

### Steps to reproduce

I'm using my jlob output: https://gitlab.com/drnfc/nix-flake

1. snapraid and configured with the snapraid module
2.  smartmontools installed with environment.systemPackages from nixpkgs unstable
3. `sudo snapraid smart`

### Expected behaviour

a breakdown of the smart data provided by snapraid

### Screenshots

_No response_

### Relevant log output

```console
sudo snapraid smart
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Smart is unsupported in this platform.
```

### Additional context

There is a merged pr, #321854 that claims to fix the issue, however the issue persists on my end

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`

### Notify maintainers

@makefu 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/556499
