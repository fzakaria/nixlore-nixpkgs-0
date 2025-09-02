From: "SudoWatson" <SudoWatson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 02 Sep 2025 00:44:32 +0000
Message-ID: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385
X-GitHub-Login: SudoWatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to close Kitty window that is not running a command displays confirmation "Are you sure you want to close this OS Window? It is running: /bin/bash"

### Steps to reproduce

1. Open Kitty
2. Close kitty via closing window
3. See confirmation message

### Expected behaviour

Does not show confirmation message when no commands running

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Original issue on Kitty repo: https://github.com/kovidgoyal/kitty/issues/8940

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-56-generic, Linux Mint, 22 (Wilma), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q3y16px26526ch2bn8hdyjz8sg1h679n-nixpkgs/nixpkgs`

### Notify maintainers

@tex @rvolosatovs @Luflosi @kashw2 @leiserfg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

EDIT: Removed references about only being an issue on "non-NixOS machines" as I've found that to no longer be true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439385
