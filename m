From: "lishaduck" <lishaduck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flow-control
Date: Sat, 04 Jul 2026 00:50:51 +0000
Message-ID: <538283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538283
X-GitHub-Login: lishaduck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- install flow-control into home-managers home.packages on macOS (probably also nix-darwin's environment.systemPackages).
- flow-control skips Hydra and fails to build locally (in CI, I unfortunately don't have a mac right now for further testing)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/332944695

### Relevant log output

```console
> error: failed to spawn and capture stdio from ./../../../var/nix/builds/nix-21040-3956527179/source/.zig-cache/o/abb9bfe2878f7e5794ee680a6d350d07/uucode_build_tables: FileNotFound
       > /nix/store/gjsz3dnzp6xy8vyq8zi60cx2ps5mmxkh-zig-0.15.2/bin/zig build-exe @.zig-cache/args/084df619450ea9e6d846deacbeb1a9bfeb823cb34a95fb5c4960c348e4b17d71
       > ./.zig-cache/o/0189a41c88c440bef01fb80f0936e19b/ts_bin_query_gen /nix/var/nix/builds/nix-21040-3956527179/source/.zig-cache/o/454f537dc679d077b174984ee5c2d2bc/bin_queries.cbor
```

### Additional context

_No response_

### System metadata

Again, I don't have a mac. This is from CI. Sorry. If it helps at all, here's the failing CI logs: https://github.com/lishaduck/nixing/actions/runs/28686036294/job/85078837329.

### Notify maintainers

@genga898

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538283
