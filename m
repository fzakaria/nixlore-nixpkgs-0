From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brotab: brotab native messaging is stored in the wrong directory
Date: Sat, 24 Jan 2026 09:02:38 +0000
Message-ID: <483303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483303
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The brotab package stores its native messaging host for firefox in the `$out/config` directory.
This makes it impossible (atleast without workaround) to use it in the `nativeMessagingHosts` parameter of `wrapFirefox`.

### Steps to reproduce

1. Try to use brotab as a native messaging host in `wrapFirefox`

### Expected behaviour

The native messaging host is stored in `$out/lib/mozilla/native-messaging-hosts/`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use a modified nixpkgs, patch is not relevant to this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-zen1, NixOS, 26.05 (Yarara), 26.05.20260112.6d29e38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/36837mv085znblvxq6fv4dnsk1zdpv9c-source`

### Notify maintainers

@doronbehar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483303
