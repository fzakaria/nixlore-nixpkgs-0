From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anytype
Date: Thu, 06 Aug 2026 10:09:24 +0000
Message-ID: <549831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549831
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#anytype`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
anytype-node_modules> building '/nix/store/sz0d4m47jjya9pi227kl64ik6xv2lpx5-anytype-node_modules-0.56.1.drv'
anytype-node_modules> Running phase: unpackPhase
anytype-node_modules> unpacking source archive /nix/store/nvfc483rbbkl3qvw56vhx2lz0yaj9w4i-source
anytype-node_modules> source root is source
anytype-node_modules> Running phase: patchPhase
anytype-node_modules> Running phase: updateAutotoolsGnuConfigScriptsPhase
anytype-node_modules> Running phase: buildPhase
anytype-node_modules> bun install v1.3.13 (bf2e2cec)
anytype-node_modules> error: Fail extracting tarball for "@esbuild/android-x64"
anytype-node_modules> error: Fail extracting tarball from @esbuild/android-x64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260802.920ebc2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260619_f8bb823a`
 - nixpkgs: `/nix/store/bammgjm7f7gr19d19lvycpyih5g53rfb-source`

### Notify maintainers

@autrimpo @adda0 @kira-bruneau @xmnlz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549831
