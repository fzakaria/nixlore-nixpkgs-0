From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvscode-server: secret storage not persistent
Date: Mon, 21 Jul 2025 14:21:24 +0000
Message-ID: <427157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427157
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using secret storage (e.g. github integration, ...), secrets get lost when reloading. This has been described in https://github.com/gitpod-io/openvscode-server/issues/544

### Steps to reproduce

- open browser page to openvscode-server
- (e.g.) log in to github
- reload page

### Expected behaviour

credentials should be retaind

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I am running with a patch to fix this: https://github.com/bendlas/openvscode-server/commit/2abbef08d29a38248cd5f9719ecfd6ce2bb104b5

However, I'm not sure if this solution is suitable for NixOS, let alone upstream.

Wanted to create the issue here, so that we can discuss solutions within NixOS.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250708.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-21.11.337311.fd3e33d696b"`
 - nixpkgs: `/nix/store/4a926zlf40y5hlc6px14jm2db4l2fxj5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427157
