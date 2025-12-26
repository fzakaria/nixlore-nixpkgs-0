From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ibus march, mtune
Date: Fri, 26 Dec 2025 19:28:27 +0000
Message-ID: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

march and mtune gcc compiler flags for entire system

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
make[3]: Leaving directory '/build/source/bindings/vala'
make[2]: Leaving directory '/build/source/bindings/vala'
Making install in pygobject
make[2]: Entering directory '/build/source/bindings/pygobject'
make[3]: Entering directory '/build/source/bindings/pygobject'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/4gi9cq2nlb5kvbw115zg11ppk8ncq59p-coreutils-9.8/bin/mkdir -p '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides'
 /nix/store/4gi9cq2nlb5kvbw115zg11ppk8ncq59p-coreutils-9.8/bin/mkdir -p '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides'
 /nix/store/4gi9cq2nlb5kvbw115zg11ppk8ncq59p-coreutils-9.8/bin/install -c -m 644 gi/overrides/IBus.py '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides'
 /nix/store/4gi9cq2nlb5kvbw115zg11ppk8ncq59p-coreutils-9.8/bin/install -c -m 644 gi/overrides/IBus.py '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides'
install: cannot create regular file '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides/IBus.py': File exists
make[3]: *** [Makefile:727: install-overridesPYTHON] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/source/bindings/pygobject'
make[2]: *** [Makefile:1029: install-am] Error 2
make[2]: Leaving directory '/build/source/bindings/pygobject'
make[1]: *** [Makefile:545: install-recursive] Error 1
make[1]: Leaving directory '/build/source/bindings'
make: *** [Makefile:719: install-recursive] Error 1
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`

```

### Notify maintainers

@ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474411
