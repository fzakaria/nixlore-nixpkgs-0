From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual BEAM languages section is out of date
Date: Mon, 02 Mar 2026 10:19:48 +0000
Message-ID: <495779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495779
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Hello, I had a look at [the BEAM languages section](https://nixos.org/manual/nixpkgs/stable/#sec-beam) of the nixpkgs manual to learn how to package a Phoenix application.

The example seems to be outdated as it shows how to use `node2nix`.

The link to the Plausible examples for the package ([here](https://nixos.org/manual/nixpkgs/stable/#mix-release-javascript-deps) and for the module ([here](https://nixos.org/manual/nixpkgs/stable/#javascript-using-node_modules) are broken. The package example is also out of date because Plausible no longer uses `yarn2nix` but it instead uses [`buildNpmPackage`](https://github.com/NixOS/nixpkgs/blob/81e440a3cef88d985f957074fdac45727ff21858/pkgs/by-name/pl/plausible/package.nix#L46) for the assets.

### Proposed solution

```markdown

```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495779
