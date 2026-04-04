From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: runTest / pkgs.testers.runNixOSTest
Date: Sat, 04 Apr 2026 09:42:07 +0000
Message-ID: <506552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506552
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

`runTest` and `pkgs.testers.runNixOSTest` (which are there to replace `nixosTest`) use the module framework for parsing their options, which is nice. However, that makes it hard to find a definitive list & "documentation" of all the options which they can parse because those are now spread among many files.

### Proposed solution

The module system allows options to be self-documenting. And there is already an mechanism which creates a reference documentation of all options available (namely "Appendix A" of the NixOS manual). Why not reuse it here and add (another) appendix to either the NixOS or nixpkgs manual?

(Maybe its possible to exclude the `nodes.*` block from this documentation, as this should be exactly the same as the current "Appendix A", just with a prefix.)

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506552
