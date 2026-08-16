From: "suikastar" <suikastar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stats: fails to launch on aarch64-darwin
Date: Sun, 16 Aug 2026 20:11:50 +0000
Message-ID: <553424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553424
X-GitHub-Login: suikastar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Stats.app crashes immediately on launch on macOS 26.6.1. I tested the same version, 3.0.6, from the official release, and it launches normally.

### Steps to reproduce

I configured stats in home.packages. It installs successfully after rebuilding, but the app crashes immediately on launch.

### Expected behaviour

I hope it can launch success like other app. 

### Screenshots

_No response_

### Relevant log output

```console
TCCDProcess: identifier=eu.exelban.Stats, pid=..., ...
attempted to call TCCAccessRequest for kTCCServiceAccessibility
without the recommended com.apple.private.tcc.manager.check-by-audit-token entitlement

-[ApplicationManager handleCASEvent:withData:]
| CAS notification for appDeath for eu.exelban.Stats

ReportCrash ... eu.exelban.Stats
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.9) 2.34.8`
 - nixpkgs: `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553424
