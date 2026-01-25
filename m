From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprtoolkit: hyprtoolkit binary is missing
Date: Sun, 25 Jan 2026 11:54:44 +0000
Message-ID: <483620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483620
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

There's no hyprtoolkit binary in the hyprtoolkit package.

### Steps to reproduce

nix run nixpkgs#hyprtoolkit

### Expected behaviour

Hyprtoolkit should open

### Screenshots

_No response_

### Relevant log output

```console
error: unable to execute '/nix/store/m8syvcmi247nqqj9x2932njzv3z0ld05-hyprtoolkit-0.5.3/bin/hyprtoolkit': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`



### Notify maintainers

@khaneliman @johnrtitor @NotAShelf @donovanglover @fufexan 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483620
