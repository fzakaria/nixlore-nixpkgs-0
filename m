From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pmbootstrap: can't find envkernel.sh
Date: Fri, 06 Mar 2026 08:36:44 +0000
Message-ID: <497134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497134
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

pmbootstrap 3.9.0 unstable version, in NixOS 25.11

I wanted to compile a kernel manually as described here: https://wiki.postmarketos.org/wiki/Compiling_kernels_with_envkernel.sh

but I can't find `envkernel.sh`

### Steps to reproduce

Just install pmbootstrap

```
$ find /nix/store envkernel.sh
find: ‘envkernel.sh’: No such file or directory

$ find ~ envkernel.sh 
find: ‘envkernel.sh’: No such file or directory
```

### Expected behaviour

find envkernel.sh somewhere

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6327.c217913993d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/acm9gg8imli9lbfdad6g9n4z0h04ff1n-nixos-25.11/nixos`

### Notify maintainers

 @onny @lucasew @ungeskriptet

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497134
