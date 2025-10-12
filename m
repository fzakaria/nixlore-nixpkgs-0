From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs
Date: Sun, 12 Oct 2025 01:21:56 +0000
Message-ID: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Invoke the darwin-rebuild command on macOS 15.6.1 (Sequoia) x86_64:

`sudo darwin-rebuild switch --flake .`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310032769

### Relevant log output

```console
building the system configuration...
warning: Git tree '/Users/ralph' is dirty
error: derivation '/nix/store/yz2bzvfyg27jmilcg4dbd80xwwqp3xp2-nodejs-22.19.0.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
task: Failed to run task "upgrade": exit status 1
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a06ll518xaj94ady3mbsl31anxkmm3x0-nixpkgs/nixpkgs`
```

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451196
