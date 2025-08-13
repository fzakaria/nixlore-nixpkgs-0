From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: speechd enabled by default on headfull systemd?
Date: Wed, 13 Aug 2025 09:23:03 +0000
Message-ID: <433324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433324
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I found that `speechd` is running on my system, and wondered what that is.

Then I found that its enabled on non-headless systems in nixos installations and was confused even more.

Google helped me with [this discourse thread](https://discourse.nixos.org/t/how-does-one-disable-the-speechd-firefox-dependency/56415/2) from what I conclude that firefox somehow needs `speechd` and (apparently?) also the service.

But it is not documented for what the service actually is.

---

Apparently, [the service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/accessibility/speechd.nix) does also not have a maintainer.

We really should have one named here if the service is enabled by default for all graphical installations, shouldn't we?

### Proposed solution

```markdown
I would love to see some documentation on this (in the service defintition, so discoverable via the search on nixos.org).

---

Besides that I propose to add someone as maintainer for that service.
```

### Notify maintainers

Pinging 

* initial package contributors @K900
* @vcunat who edited the [relevant lines in `graphical-desktop.nix`](https://github.com/NixOS/nixpkgs/commit/1e9b3c1af1e30618a267d0c2a8c7038696d6f71a) "recently"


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
GitHub: https://github.com/NixOS/nixpkgs/issues/433324
