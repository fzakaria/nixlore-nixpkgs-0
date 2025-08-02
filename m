From: "theinhumaneme" <theinhumaneme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PSD: support for browsers under contrib
Date: Sat, 02 Aug 2025 16:56:21 +0000
Message-ID: <430416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430416
X-GitHub-Login: theinhumaneme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am using brave and zen-browser, the support for these packages are not enabled by default on the PSD package, it is recommended to move these browser config from the contrib folder to the common/browser folder on other distributions to enable support, is it possible to copy the contents in the contrib folder to the common/browsers folder during the install phase to enable support for these browsers too?

Sorry to add this as a bug request, I couldn't find a feature request type

### Steps to reproduce

none

### Expected behaviour

feature to add browsers under contrib to the psd package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250731.94def63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.8.4) 2.30.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dws72c03fld2qk763wrlpahvp53sky6b-source`

### Notify maintainers

@prikhi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430416
