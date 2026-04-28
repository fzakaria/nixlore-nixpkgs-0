From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caffeine: does not work due to missing permissions
Date: Tue, 28 Apr 2026 13:18:20 +0000
Message-ID: <514418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514418
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`nixos-unstable`

### Describe the bug

Even after granting accessibility perms to `Caffeine.app` it still thinks it has no perms and asks for perms again.

### Steps to reproduce

1. Install `caffeine` from nixpkgs by any method
2. Run `caffeine`
3. Try to turn `caffeine` on
4. Follow prompts to grant accessibility perms
5. Try to turn `caffeine` on again

### Expected behaviour

It works lol

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Used to work a week ago so I figure it's the source build that caused this. Also, using the app directly from upstream still works, so the nixpkgs build is just broken.

### System metadata

aarch64-darwin

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@emilytrau
@maxbrunet since you made the commit ff3a83476cded325d47753ea8bf4bf565310499c

Also, I can't even find the associated PR for ff3a83476cded325d47753ea8bf4bf565310499c, what's up with that?

https://github.com/user-attachments/assets/71ca9917-edab-4b59-be6d-acc4cedd3fb9

EDIT: after running some queries locally it seems to be from https://github.com/NixOS/nixpkgs/pull/470804

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514418
