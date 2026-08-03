From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Mon, 03 Aug 2026 06:51:14 +0000
Message-ID: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

https://github.com/NixOS/nixpkgs/pull/544598 dropped a package that was used as an optional dependency of many GTK themes, which were mostly dropped alongside it. Since then, there have been at least 4 revert PRs for individual packages, one PR to fix a module breakage as a result of a leaf package being dropped, and at least one maintainer that claimed they didn't get the ping.

It wasn't a big deal this time, mostly creating some additional noise as package drops get reverted with mostly minor tweaks, and mildly annoying probably about a dozen people that can't or won't for whatever reason open their own revert PRs and take over maintainership of the dropped package they were using. But, if steps are not taken to avoid this, if a similar situation happened that ended up affecting a lot more people, it'd hardly be reasonable to say that we weren't forewarned.

### Proposed solution

```markdown
The process for removing a dependency used by many dependents, especially when that dependency is used optionally, should be better documented (likely: creating a tracking issue, notifying maintainers, and determining the timeline for when a maintainer can be said to be inactive; as well as hard guidelines for the number of affected packages that trigger these rules). I'll probably make a PR at some point but I wanted to open an issue first just to let people discuss ideas.
```

### Side note

From experience, I know this post pointing at a specific instance of an issue can absolutely be interpreted the wrong way. This request for documentation is **intentionally not** calling anyone out here, because while this was a minor snafu, _no one did anything wrong_. I'm pointing at something that happened, to make the point that _despite_ everyone doing things by the book, there was still an issue. That points at the problem being structural and the correct fix being to make guidelines. Hence me opening this issue to discuss.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548704
