From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man: can't resolve man7/groff_man.7
Date: Wed, 11 Mar 2026 13:44:04 +0000
Message-ID: <498875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498875
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Man spits error `can't resolve man7/groff_man.7` when trying to watch man page for man itself (after that man page is shown). Basically the same as described in https://askubuntu.com/questions/1521258/what-means-cant-resolve-man7-groff-man-7 and https://bugs-devel.debian.org/cgi-bin/bugreport.cgi?bug=1101827. Although I am not sure which package exactly this issue belongs to.

### Steps to reproduce

```
$ man man
/run/current-system/sw/bin/man: can't resolve man7/groff_man.7
```

### Expected behaviour

no error is shown

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`
```

### Notify maintainers

@mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498875
