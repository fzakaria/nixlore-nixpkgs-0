From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: boost182.aarch64-darwin
Date: Sun, 20 Jul 2025 13:42:20 +0000
Message-ID: <426934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426934
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

On a Darwin System, boost-1.8.2 is failing to build.

Apparently it is also failing on Hydra, last successful build was 6 days ago: https://hydra.nixos.org/build/302518538

On my system it fails with the exact same error.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302518538

### Relevant log output

```console
sanitiseHeaderPaths: sanitising header path in /nix/store/cisfk7wp3llzicrrxdg031c7y6dl8qfs-boost-1.82.0-dev/include/boost/serialization/smart_cast.hpp
sanitiseHeaderPaths: sanitising header path in /nix/store/cisfk7wp3llzicrrxdg031c7y6dl8qfs-boost-1.82.0-dev/include/boost/serialization/level.hpp
sanitiseHeaderPaths: sanitising header path in /nix/store/cisfk7wp3llzicrrxdg031c7y6dl8qfs-boost-1.82.0-dev/include/boost/serialization/array_wrapper.hpp
sanitiseHeaderPaths: sanitising header path in /nix/store/cisfk7wp3llzicrrxdg031c7y6dl8qfs-boost-1.82.0-dev/include/boost/serialization/collection_size_type copy.hpp
libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory
/nix/store/w3q1nvfb44cmc0a3pdky0654ll7nca7n-signing-utils: line 24: 64192 Abort trap: 6           /nix/store/dqrpsqnanf3cr9nalcnl7pvbdwrqrwfk-sigtool-0.1.3/bin/sigtool --file "$file" check-requires-signature
Unexpected exit status from sigtool: 134
```

### Additional context

_No response_

### System metadata

I don't have access to my Darwin System right now, the failure has been detected on a GitHub Action job.

### Notify maintainers

@hjones2199 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426934
