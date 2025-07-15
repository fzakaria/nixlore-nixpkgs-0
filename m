From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird: can't drag and drop attachment
Date: Tue, 15 Jul 2025 09:20:15 +0000
Message-ID: <425355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425355
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In thunderbird, I sometimes get bugs when I try to drag and drop an attachement, where a completely unrelated file with the `eml` extention (typically located in `/tmp/dnd_file-X/foo.eml`) is attached instead of my original file (e.g. pdf):

https://github.com/user-attachments/assets/364c7343-2ef2-4ff9-827a-288826ac21a8

I don't know if this is a thunderbird-related bug, or nixos-specific bug, so I also reported it upstream https://bugzilla.mozilla.org/show_bug.cgi?id=1977336 I also remember that I sometimes have similar bugs in firefox (today it seems like firefox works) and this is not very new, I experienced it also in older versions of NixOS. https://bugzilla.mozilla.org/show_bug.cgi?id=1799380 mentions a link to portals, so I was thinking that NixOs may configured poorly the portals? (I have nothing related to portals in my config, just do the default setting)

### Steps to reproduce

Drag and drop a pdf file when writing an email

### Expected behaviour

The pdf file should be attached.

### Screenshots

See above

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250620.b2485d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`


### Notify maintainers


@lovesegfault @nbp @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425355
