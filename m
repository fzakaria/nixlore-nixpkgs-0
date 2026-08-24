From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nomacs
Date: Mon, 24 Aug 2026 18:07:59 +0000
Message-ID: <556142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556142
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305826688

### Relevant log output

#### hydra error:

```console
/nix/store/3g3sgwpnig8sd0w9wbs7d5gy512r43cq-bash-5.3p3/bin/bash: line 1: rsync: command not found
make[2]: *** [CMakeFiles/copy_bundle_plugins.dir/build.make:71: CMakeFiles/copy_bundle_plugins] Error 127
make[1]: *** [CMakeFiles/Makefile2:481: CMakeFiles/copy_bundle_plugins.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

#### local error:

```console
error: Refusing to evaluate package 'kimageformats-6.29.0' in /Users/sturdily0007/git/nixpkgs/pkgs/kde/frameworks/kimageformats/default.nix:11 because it is not available on the requested hostPlatform:
hostPlatform.system = "aarch64-darwin"
```

### Additional context

If kimageformats isn't available on darwin, it should be an optional dep

### System metadata

aarch64-darwin

### Notify maintainers

@mindavi
@ppenguin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556142
