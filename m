From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyroaring: Revert of 5ad6143e2eb3bd376c6f7673bfbca680c8c479e9 necessary.
Date: Wed, 17 Sep 2025 15:25:39 +0000
Message-ID: <443777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443777
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I created https://github.com/NixOS/nixpkgs/pull/436908 some time ago, and pinged for a merge. The fix was to override `cython` so that `pyroaring` would build correctly..

However, https://github.com/NixOS/nixpkgs/pull/442181 fixed this before my PR got merged, and therefore we now have two differing solutions. One modifies `setup.py` (https://github.com/NixOS/nixpkgs/pull/442181) and the other overrides `cython` (my version).

We should revert one or the other, and backport that to 25.05.

I am happy for my PR - https://github.com/NixOS/nixpkgs/pull/436908 - to be reverted.

cc/ @SuperSandro2000 - sorry for any confusion or mistake on my part, I simply didn't realise `pyroaring` had already been patched and merged in Nixpkgs.

### Steps to reproduce

See description - this is a revert request.

### Expected behaviour

See description - this is a revert request.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

See description - this is a revert request.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443777
