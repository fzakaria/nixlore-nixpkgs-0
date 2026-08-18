From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_latest.opensnitch-ebpf
Date: Tue, 18 Aug 2026 14:43:09 +0000
Message-ID: <553951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553951
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342446830

### Relevant log output

```console
In file included from /nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/include/linux/ftrace.h:23:
/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/arch/x86/include/asm/ftrace.h:9:3: error: Compiler does not support fentry?
    9 | # error Compiler does not support fentry?
      |   ^
2 warnings and 1 error generated.
make: *** [Makefile:98: opensnitch-dns.bc] Error 1
```

### Additional context

_No response_

### System metadata

x86_64-linux

### Notify maintainers

@onny @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553951
