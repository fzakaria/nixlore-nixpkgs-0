From: "MicroTransactionsMatterToo" <MicroTransactionsMatterToo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.rider: libstc++ missing or unresponsive on launch
Date: Sat, 01 Aug 2026 06:35:52 +0000
Message-ID: <547981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547981
X-GitHub-Login: MicroTransactionsMatterToo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When launched from the terminal, a dialog appears indicating libstdc++ is missing. Rider runs, but only in a very limited capacity
When launching via dmenu, the dialog typically does not show, but Rider is completely unresponsive and must be killed.
Launching via Jetbrains Toolbox (which automatically picks up Nix's Rider install) works fine

### Steps to reproduce

Install jetbrains.rider
Attempt to launch

### Expected behaviour

That it launches and functions

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.20260731.5b4f72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/86byf0qaz7f0vgj7x4km4zc9q446skd0-source`

### Notify maintainers

@raphaelr @leona-ya @theCapypara @jamesward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547981
