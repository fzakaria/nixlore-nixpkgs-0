From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Firefox Crashes when Opening Links in Element
Date: Wed, 11 Mar 2026 17:02:28 +0000
Message-ID: <498954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498954
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When opening Links in Element (be it a normal Link in a Chat when trying to login via SSO) Firefox crashes.
This only happens when Firefox isn't started alreadyx, if there is a firefox instance running the new Tab opens without any issues. Opening Links via `xdg-open` also works without Issues.

### Steps to reproduce

1. Open Element
2. Click on Link
3. Firefox crash report is shown

### Expected behaviour

Firefox Opens the URL of the Link

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This might be related to #160923. Also, I'd like to highlight the last line of firefoxes crashreport, which might suggest that this is related to some binary not beeing NixOS Compatible?

I'm also not entirely shure if this is related to firefox or to element 😅 

I posted the Log on Pastebin, as it would not fit into the Input Form on Github, you can find it here -> https://pastebin.com/bw55B70b

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos, nixos-unstable"`
 - channels(isiko404): `"nixos-stable-23.05, nixos-unstable"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@booxter @mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498954
