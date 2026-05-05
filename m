From: "severchyk" <severchyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warp-terminal: new package uses APFS, unable to open
Date: Tue, 05 May 2026 16:03:17 +0000
Message-ID: <516928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516928
X-GitHub-Login: severchyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Warp now uses APFS dmg for distribution, which the undmg can't handle.

I read another Nix user's post that 7zz or Apple's hdutil worked.

I believe the fix here is the same as for Obsidian:

https://github.com/NixOS/nixpkgs/issues/388526

### Steps to reproduce

Install the latest version.

### Expected behaviour

Able to open.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/23mxvn24bjb8s3w1spp2ab78gaz304qp-warp-terminal-0.2026.04.15.08.45.stable_04.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ys571k88pqs6jqhvm17i13r07cd3hxl5-warp-terminal-0.2026.04.15.08.45.stable_04
       Last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vh8bs7r2mpf4084vxmm6x9ri6iisd39c-Warp.dmg
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/vh8bs7r2mpf4084vxmm6x9ri6iisd39c-Warp.dmg
       For full logs, run:
         nix log /nix/store/23mxvn24bjb8s3w1spp2ab78gaz304qp-warp-terminal-0.2026.04.15.08.45.stable_04.drv
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.4.0, macOS 26.4.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.6+1`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/ps8fhbglachs62pf47aw3rzx8zfij8sp-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@imadnyc @FlameFlag @JohnRTitor @i-am-logger 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516928
