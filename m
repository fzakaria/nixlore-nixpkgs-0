From: "sand4rt" <sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yazi: `programs.yazi.settings.vfs` does not work
Date: Tue, 17 Feb 2026 17:18:31 +0000
Message-ID: <491444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491444
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

setting `programs.yazi.settings.vfs` adds to `~/.config/yazi/yazi.toml` instead of creating a new file called: `~/.config/yazi/vfs.toml`.

docs: https://yazi-rs.github.io/docs/configuration/vfs/

### Steps to reproduce

1. set `programs.yazi.settings.vfs`
2. look into `~/.config/yazi/yazi.toml` and see the that the vfs section is added there instead of in `~/.config/yazi/vfs.toml` as described in the docs: https://yazi-rs.github.io/docs/configuration/vfs/

### Expected behaviour

to add the settings to a file called `~/.config/yazi/vfs.toml`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@linsui @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491444
