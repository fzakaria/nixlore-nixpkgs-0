From: "Nothing4You" <Nothing4You@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kvazaar
Date: Tue, 28 Apr 2026 08:02:02 +0000
Message-ID: <514347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514347
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix shell github:NixOS/nixpkgs/d5a81777eaf58f0503cc8e52c65631c5f834588c#kvazaar`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327024938

### Relevant log output

```console
15% tests passed, 11 tests failed out of 13

Total Test time (real) =   3.93 sec

The following tests FAILED:
          1 - test_tools (Failed)
          2 - test_smp (Failed)
          3 - test_pu_depth_constraints (Failed)
          4 - test_mv_constraint (Failed)
          5 - test_interlace (Failed)
          6 - test_gop (Failed)
          7 - test_owf_wpp_tiles (Failed)
          8 - test_weird_shapes (Failed)
         11 - test_invalid_input (Failed)
         12 - test_intra (Failed)
         13 - test_rate_control (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - nixpkgs: `/nix/store/i2gsp87gqp16whm9mw0ybk9n84zir01x-source`

### Notify maintainers

@jopejoe1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514347
