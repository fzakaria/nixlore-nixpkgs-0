From: "thkoch2001" <thkoch2001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: xslt rendering broken, gives white (blank) page
Date: Sun, 03 Aug 2025 15:17:22 +0000
Message-ID: <430666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430666
X-GitHub-Login: thkoch2001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When opening an XML file with an XSLT stylesheet, I only see a blank page. I tried the same thing on Debian now (chromium 138.0.7204.183) and I see the XML correctly processed by the XSLT stylesheet.

### Steps to reproduce

Open one of these links with chromium and you will see nothing:

- https://www.bennadel.com/rss
- https://wip.tf/posts/index.xml

### Expected behaviour

The above sites should render as an HTML page

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I also tried running `chromium --enable-logging --v=1 --enable-logging=stderr` from the console but saw nothing relevant in the logs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.807313.59e69648d345`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/ypg5dfrai9kw90jny6azphgypshy0fsj-nixos-25.05/nixos`

### Notify maintainers

@networkException @emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430666
