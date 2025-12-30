From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jedit
Date: Tue, 30 Dec 2025 05:22:48 +0000
Message-ID: <475228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475228
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build the src attribute

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❮ nix build .#jedit.src --substituters "" -L
jEdit-jedit> exporting https://svn.code.sf.net/p/jedit/svn/jEdit/tags/jedit-5-7-0 (rHEAD) into /nix/store/k8d5my3d5i0vvhiari6d103x0gs5i46a-jEdit-jedit-5-7-0-rHEAD
jEdit-jedit> svn: E170000: URL 'https://svn.code.sf.net/p/jedit/svn/jEdit/tags/jedit-5-7-0' doesn't exist
error: Cannot build '/nix/store/rjv16jwfwgn6l7zxy10i7c4rpb4ns8wy-jEdit-jedit-5-7-0-rHEAD.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k8d5my3d5i0vvhiari6d103x0gs5i46a-jEdit-jedit-5-7-0-rHEAD
       Last 2 log lines:
       > exporting https://svn.code.sf.net/p/jedit/svn/jEdit/tags/jedit-5-7-0 (rHEAD) into /nix/store/k8d5my3d5i0vvhiari6d103x0gs5i46a-jEdit-jedit-5-7-0-rHEAD
       > svn: E170000: URL 'https://svn.code.sf.net/p/jedit/svn/jEdit/tags/jedit-5-7-0' doesn't exist
       For full logs, run:
         nix log /nix/store/rjv16jwfwgn6l7zxy10i7c4rpb4ns8wy-jEdit-jedit-5-7-0-rHEAD.drv
```

### Additional context

_No response_

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251204.4c25e2d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `not found`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475228
