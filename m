From: "cmskog" <cmskog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ly
Date: Mon, 09 Feb 2026 20:04:25 +0000
Message-ID: <488836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488836
X-GitHub-Login: cmskog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build under nixos-unstable d6c71932130818840fc8fe9509cf50be8c64634f

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
In the postPatch function this link command is run "ln -s /nix/store/qzrbq6rhhgsgdad8a0aamjf96j8x39zs-zig-packages $ZIG_GLOBAL_CACHE_DIR/p".
However, ZIG_GLOBAL_CACHE_DIR env is not set so the command fails with trying to link to the "/p" path.
In one of the the commits(e20232eab6909f5218da6c8919d155538cca25fb) up to d6c71932130818840fc8fe9509cf50be8c64634f, ZIG_GLOBAL_CACHE_DIR setup is moved configurePhase.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05pre940249.00c21e4c93d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"musnix, nixos"`
 - nixpkgs: `/nix/store/ddk3kn70m23phndxmw213bp1l9rsx35z-nixos/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/488836
