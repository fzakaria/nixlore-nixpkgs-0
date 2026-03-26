From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: HTML manual for `example` / `defaultText` escapes sequences `''` and `${...}`
Date: Thu, 26 Mar 2026 14:39:42 +0000
Message-ID: <503758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503758
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

In values for options' `example` and `defaultText` fields, I occasionally find myself constructing complex expressions, including multi-line strings (`''`) and string interpolation (`${...}`).

When rendered in the HTML manual's `options.html`, however, this tends to get rendered in blocks starting and ending with `''`, that for some reason appear to escape both of these - with `''` turning into `'''`, and `${...}` into `''${...}`.


### Proposed solution

```markdown
Not escaping these -- and preferably not even rendering the `''` quotes at the start and end of `example` and `defaultText` fields rendered in the manual.
```

### Notify maintainers

@friedow @wamirez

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503758
