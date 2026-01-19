From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: reversal-icon-theme
Date: Mon, 19 Jan 2026 03:43:33 +0000
Message-ID: <481518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481518
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```nix
reversal-icon-theme.override {
  colorVariants = [ variant ];
}
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
reversal-icon-theme> Running phase: installPhase
reversal-icon-theme> ERROR: Unrecognized installation option '-pink'.
reversal-icon-theme> Try './install.sh --help' for more information.
```

### Additional context

It seems that the upstream `install.sh` CLI has changed in a breaking manner.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), no_git_metadata`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.5`
 - nixpkgs: `/nix/store/wbzhfc7wc3yqz7wnlhv0warb7430fgya-nixpkgs`



### Notify maintainers

@romildo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481518
