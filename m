From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cardinal: fails to restore its patch (plugins)
Date: Thu, 12 Feb 2026 13:47:49 +0000
Message-ID: <489794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489794
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Cardinal fails to load its patch on DAW project load. Cardinal 26.01 build from GitHub releases on Linux Mint does not have this issue.

### Steps to reproduce

1) Launch REAPER (also tested in Renoise)
2) Add any Cardinal plugin (e.g. Cardinal Synth VSTi3)
3) Make any adjustment to the default patch (e.g. hover over a module and press delete or turn a knob)
4) Save the project and load it (or unload the plugin)
5) Check if your patch is restored correctly

### Expected behaviour

Cardinal restores the patch (like on Windows, Linux Mint, ...)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Logs and more info here: https://github.com/DISTRHO/Cardinal/issues/888

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260212.e719708`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(user): `""`
 - nixpkgs: `/nix/store/hdaf0jiz11xjgib1kmg69f608cdfz2bn-source`

### Notify maintainers

@magnetophon @PowerUser64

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489794
