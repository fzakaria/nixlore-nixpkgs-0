From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge-rev: Incompatible with mihomo 1.19.27
Date: Thu, 25 Jun 2026 03:24:13 +0000
Message-ID: <535128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535128
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

clash-verge-rev 2.5.1 is incompatible with mihomo 1.19.27. This is fixed upstream but no release has been made yet.

See upstream issue https://github.com/clash-verge-rev/clash-verge-rev/issues/7282

### Steps to reproduce

Run clash-verge-rev. The proxy works, but the list is empty and many controls are unavailable. See issue link above.

### Expected behaviour

clash-verge-rev works and can control mihomo.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Fixed upstream, but it seems difficult to backport

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7+4`
 - nixpkgs: `/home/dram/code/config`


### Notify maintainers

@HHR2020 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535128
