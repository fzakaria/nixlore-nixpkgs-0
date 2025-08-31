From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make 'marked as insecure, refusing to evaluate' eval errors' cause more obvious
Date: Sun, 31 Aug 2025 12:24:29 +0000
Message-ID: <438881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438881
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Currently, you have to dig through the trace of your eval to find out what is pulling in a marked-as-insecure deriv, which is annoying. This is example after the addition of knownVulnerabilities to qt5.qtwebengine where jellyfin-media-player became insecure.

The part we care about
https://github.com/user-attachments/assets/7b3938c7-bd8d-48b0-be7b-c6e52dc512fe

What it is buried in
https://github.com/user-attachments/assets/945f5661-a7dc-4b84-a348-0d32117b8a64

### Proposed solution

Add ", as part of /nix/store/..."  after "refusing to evaluate", or similar.

https://github.com/user-attachments/assets/91b7c690-a9bb-4ab0-99a5-264b920eee86

Could be a dupe of #209804 but it has had no recent mention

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438881
