From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: prePhases & postPhases
Date: Fri, 13 Nov 2026 19:36:47 +0000
Message-ID: <587810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587810
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

The documentation for the pre and post phases is lacking, being made of just `Hook executed at the start/end of the X phase`.

Because of this, there seems to be a bunch of packages that do patching in postUnpack, even tho they might supposed to be doing in postPatch.

https://github.com/NixOS/nixpkgs/pull/587301#issuecomment-6847684987

Because the documentation is not clear, I'm not the first, nor will I be the last that misunderstands, and use a pre/post phase in an unintended way.

### Proposed solution

Hopefully, this should be an easy thing to fix if the knowledgeable people from this community are willing to take a bit of time and write a few words and examples.

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases

Maybe it would be helpful if someone could add a `"3.skill: trivial"` label to it. Don't quote me on that.

This could also be incorporated into a `"3.skill: sprintable"` issue where what belongs in prePatch/postPatch could be moved from postUnpack, for the packages in cause.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/587810
