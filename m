From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading Documentation: GitHub issue template "build failures" on evaluation errors
Date: Tue, 28 Jul 2026 00:26:13 +0000
Message-ID: <546498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546498
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

(I hope its okay to mention this here as a "documentation" issue.)

https://github.com/NixOS/nixpkgs/blob/0ac2ce938d4afdb22447935ef654023f3ae06749/.github/ISSUE_TEMPLATE/04_build_failure.yml?plain=1#L57-L58

The template states I should use the search function for searching the last build *job*. But that information is not helpful in case of evaluation errors, quite the opposite actually. Because then e.g. when the package is only failing in stable but not in unstable, you find a lot of recent successful jobs. But only when digging through the last evaluation from the target channel, then you can find your package "listed" in the evaluation errors using the browser search ([link](https://hydra.nixos.org/eval/1827520?filter=&compare=1827517&full=1#tabs-errors), context was #546491):

https://github.com/user-attachments/assets/6b61e70b-cd7e-4cc0-abe7-9ea500c66792

### Proposed solution

I see two possible solutions:
- adapting this text somehow (I have no idea how) to provide a better guidance for reporting evaluation errors
- adding a completely new template to make it easier to differentiate those (maybe useful when the reason is e.g. insecure dependency?)

### Notify maintainers

I do not know any maintainer list for the issue templates, so I list the last 3 authors (excluding treewide commits): @Prince213 @yayayayaka @emilazy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546498
