From: "guicybercode" <guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix daemon crash on macOS 26 Beta
Date: Fri, 05 Dec 2025 16:43:55 +0000
Message-ID: <468168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468168
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Nix daemon crash on macOS 26 Beta

When trying to run packages (e.g., nix run nixpkgs#hello), users get “daemon disconnected unexpectedly”.

The error appears even after a successful installation of Nix.

Logs show Objective-C related failures (objc[8879]: +[NSCharacterSet ...]).

Expected behavior: the command should print “Hello, world!”, but the daemon crashes instead.

### Steps to reproduce

The crash can be reproduced by installing Nix on macOS 26 Developer Beta 1 and attempting to run any package, which immediately causes the daemon to disconnect unexpectedly.

### Expected behaviour

The Nix client connects successfully to the Nix daemon.  The daemon processes the request without crashing.  The package hello is built or fetched from cache. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

accepted connection from pid 8877, user ...
objc[8879]: +[NSCharacterSet ...]
Nix daemon disconnected unexpectedly (maybe it crashed?)


### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468168
