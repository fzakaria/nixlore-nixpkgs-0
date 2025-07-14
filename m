From: "psyolia" <psyolia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger-live-desktop: ERR failed loading file
Date: Mon, 14 Jul 2025 14:40:02 +0000
Message-ID: <425116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425116
X-GitHub-Login: psyolia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The App does not start. Returns the following error when attempting to start it:

```
Error: ERR_FAILED (-2) loading 'file:///nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/resources/app.asar/.webpack/index.html?appDirname=%2Fnix%2Fstore%2Fr682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted%2Fresources%2Fapp.asar%2F.webpack&theme=null&appLocale=en-GB&systemLocale=en-GB'
    at rejectAndCleanup (node:electron/js2c/browser_init:2:79423)
    at finishListener (node:electron/js2c/browser_init:2:79585)
    at WebContents.stopLoadingListener (node:electron/js2c/browser_init:2:79972)
    at WebContents.emit (node:events:531:35)
    at n.emit (/nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/resources/app.asar/.webpack/main.bundle.js:40:16563)
    at WebContents.callbackTrampoline (node:internal/async_hooks:130:17)
```

### Steps to reproduce

1. start application from terminal to see output:
```sh
ledger-live-desktop
```
2. Observe output

### Expected behaviour

App should start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers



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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425116
