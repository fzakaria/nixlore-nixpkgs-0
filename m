From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: homepage-dashboard (kubernetes connection)
Date: Mon, 13 Oct 2025 05:50:07 +0000
Message-ID: <451567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451567
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I tried to use the kubernetes functionality. In my config I added:
`kubernetes = { mode = "default"; }`

What I'm unclear about: The upstream documentation seems to assume that homepage-dashboard is also running in kubernetes, which of course is not the case here.

I enabled debug logging and I can see that homepage-dashboard can't establish a connection to kubernetes. Adding a KUBECONFIG environment variable pointing to a readable kubeconfig file also didn't work.

### Proposed solution

```markdown
If the kubernetes functionality has been tested, can you add some more documentation to make clear how to set this up?
```

### Notify maintainers

@jnsgruk 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451567
