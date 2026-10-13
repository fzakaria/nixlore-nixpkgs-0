From: "JimmyCabbage" <JimmyCabbage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R: help() doesn't work without manually setting pager
Date: Tue, 13 Oct 2026 21:23:31 +0000
Message-ID: <573778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573778
X-GitHub-Login: JimmyCabbage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

By default running `help()` or `?` function in R leads to no output.
Only when manually setting the pager with by running something like `options(pager="/usr/bin/less")` or putting the same in `~/.Rprofile` does a pager & documentation actually open up.

### Steps to reproduce

Run `nix-shell -p R` in a terminal, run `R`, and then enter in `?help` or `help()`.

### Expected behaviour

The documentation for help should show up upon entering `?help` or `help(hel;)`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/635dvfhdalfay8140h47440yscfzba1s-nixpkgs-26.05/nixpkgs`

### Notify maintainers

@jbedo @timokau @7c6f434c @collares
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
GitHub: https://github.com/NixOS/nixpkgs/issues/573778
