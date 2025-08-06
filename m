From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: orca-slicer dependancy webkitgtk-2.48.5+abi=4.0
Date: Wed, 06 Aug 2025 19:33:55 +0000
Message-ID: <431552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431552
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Recently in the last 1 week or so, the `orca-slicer` package triggers a build for `webkitgtk-2.48.5+abi=4.0` locally on my machine. I was able to confirm that commenting out the `orca-slicer` package in my configuration will skip over the build process for `webkitgtk-2.48.5+abi=4.0`.

My system with 32GB ram will lock up during the build process for `webkitgtk`. I tried using the ` -j 1` option during the build process, but it still locks up and I can see that the last thing that my KDE System Monitor sees (before the whole system is locked up) is usage of nearly all available ram.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/304155314

### Relevant log output

```console
A build will start doing the following and continuously change the following log line.
[1/0/15 built] building webkitgtk-2.48.5+abi=4.0 (unpackPhase): ...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250803.5b09dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(shyuen): `"nixos"`
 - channels(root): `"home-manager, nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`


### Notify maintainers


hello@zhaofeng.li,
ondrej@vlach.xyz,
mail@pablo.tools,
liberodark@gmail.com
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
GitHub: https://github.com/NixOS/nixpkgs/issues/431552
