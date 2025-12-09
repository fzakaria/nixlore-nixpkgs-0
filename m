From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: nixos/systemd/user requires linger enabled
Date: Tue, 09 Dec 2025 11:00:10 +0000
Message-ID: <469258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469258
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

On a minimal tty NixOS install, I was surprised when `systemd.user.tmpfiles.rules` was silently ignored. Upon investigation, it's because there's no systemd user session (`user@${uid}.service`) until lingering is enabled for that user. (see #3702) User services are similarly not started.

There **is** a note in the man page for `users.users.<name>.linger` but it does not fully describe that it is required to use `systemd.user.*` configuration options.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469258
