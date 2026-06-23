From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.torch: pytorch gfx1010 support (and gfx1012)
Date: Tue, 23 Jun 2026 17:32:40 +0000
Message-ID: <534676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534676
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

So it seems like gfx1010 support in the pytorch package is currently disabled with a comment that it should be tested again after Rocm is updated. Rocm is now up to 7.2.3 and I think gfx1010 landed at some point and it should work? I tried removing the gfx1010 line and recompiled pytorch, which took some time and I didn't have success using it. But I don't have too much experience with pytorch, nor compiling it so that could be just me. Also sometimes I feel like my gpu is just faulty..
Would be glad if someone can take a look, or tell me what to do to test it properly.

https://github.com/NixOS/nixpkgs/blob/375698fc67c286eb0cdcc86cf9e291307999ca68/pkgs/development/python-modules/torch/source/default.nix#L181-L188

### Steps to reproduce

.

### Expected behaviour

working pytorch on gfx1010

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.91, NixOS, 26.05 (Yarara), 26.05.652.e8e446a36117`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2

### Notify maintainers

@caniko
@GaetanLepage
@LunNova
@teh
@thoughtpolice
@tscholak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534676
