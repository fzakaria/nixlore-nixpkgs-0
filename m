From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: welkin
Date: Tue, 30 Dec 2025 23:25:28 +0000
Message-ID: <475439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475439
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build the src

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/x07x97a94f0zd3f245haqbjfnhrq04l8-welkin-r9638.drv
building '/nix/store/x07x97a94f0zd3f245haqbjfnhrq04l8-welkin-r9638.drv'...
exporting http://simile.mit.edu/repository/welkin (r9638) into /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
svn: E170013: Unable to connect to a repository at URL 'http://simile.mit.edu/repository/welkin'
svn: E175003: The server at 'http://simile.mit.edu/repository/welkin' does not support the HTTP/DAV protocol
error: Cannot build '/nix/store/x07x97a94f0zd3f245haqbjfnhrq04l8-welkin-r9638.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
       Last 3 log lines:
       > exporting http://simile.mit.edu/repository/welkin (r9638) into /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
       > svn: E170013: Unable to connect to a repository at URL 'http://simile.mit.edu/repository/welkin'
       > svn: E175003: The server at 'http://simile.mit.edu/repository/welkin' does not support the HTTP/DAV protocol
       For full logs, run:
         nix log /nix/store/x07x97a94f0zd3f245haqbjfnhrq04l8-welkin-r9638.drv
```

### Additional context

N/A

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

@7c6f434c 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475439
