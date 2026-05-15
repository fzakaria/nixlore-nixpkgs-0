From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logseq: slow to start
Date: Fri, 15 May 2026 22:52:56 +0000
Message-ID: <520647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520647
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Very slow to start and complains loudly when it does start "This plugin X takes too long to load, affecting the application startup time and potentially causing other plugins to fail to load." for every plugin.

### Steps to reproduce

Start logseq.

### Expected behaviour

Should not be slow to start.

### Screenshots

_No response_

### Relevant log output

```console
(rsapi) init loggers
(node:10888) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
07:19:04.422 › Logseq App(0.10.15) Starting...
07:19:04.429 › restore proxy settings {:type "system"}
07:19:04.429 › set proxy to {:type "system"}
07:19:04.442 › :electron.git/set-auto-commit-interval 60
(node:10888) [DEP0176] DeprecationWarning: fs.W_OK is deprecated, use fs.constants.W_OK instead
07:20:09.766 › :electron.handler/watch-dir {:path "/home/brian/.logseq/config"}
07:20:09.780 › :electron.handler/unwatch-dir {:path "/home/brian/Logseq"}
07:20:09.781 › :electron.handler/watch-dir {:path "/home/brian/Logseq"}
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.137, NixOS, 25.11 (Xantusia), 25.11.20260505.0c88e1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/7w2x8yric1i39jc4prsj2s1xrabm71yx-source`


### Notify maintainers

@TomaSajt
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520647
