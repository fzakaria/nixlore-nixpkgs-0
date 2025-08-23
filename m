From: "Propfend" <Propfend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: Broken link
Date: Sat, 23 Aug 2025 21:11:59 +0000
Message-ID: <436290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436290
X-GitHub-Login: Propfend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I created a `sum.nix` file and i'm calling in the wrong way:
```nix
{ num1, num2 } : num1 + num2
```
```bash
❯ nix-instantiate sum.nix
error: cannot evaluate a function that has an argument without a value ('num1')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at ~/sum.nix:1:3:
            1| { num1, num2 } : num1 + num2
             |
```
But the [link to construct](https://nix.dev/manual/nix/2.28/language/constructs.html#functions) is broken. It seems it was renamed to [`syntax`](https://nix.dev/manual/nix/2.21/language/constructs#functions).

### Proposed solution

```markdown

```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436290
