From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bottle Bug again: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Wed, 12 Aug 2026 09:26:07 +0000
Message-ID: <551802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551802
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Exactly the same as https://github.com/NixOS/nixpkgs/issues/311004
No videos playing in game with error `winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?`

### Steps to reproduce

1. Open game "Hollow Knight"
2. Notice no videos playing
3. Check bottles logs and see this
`winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?`

### Expected behaviour

Videos work in game

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Both 26.05 and 26.11 experience the same issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260808.8b8c811`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`

### Notify maintainers

@SuperSamus 
I saw you also be mentioned in last issue...

Thank you so much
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
GitHub: https://github.com/NixOS/nixpkgs/issues/551802
