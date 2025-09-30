From: "guilherme-takata" <guilherme-takata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstat: Cannot install nushell plugins
Date: Tue, 30 Sep 2025 01:35:34 +0000
Message-ID: <447363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447363
X-GitHub-Login: guilherme-takata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Cannot install nushell plugins, tried with gstat and formats, none suceeded

### Steps to reproduce

Add the gstat plugin to programs.nushell in home manager file

```
    nushell = {
      enable = true;
      plugins = [
        pkgs.nushellPlugins.formats
        pkgs.nushellPlugins.gstat
      ];
    };

```

### Expected behaviour

Should install the plugin and make it available from the shell

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/cgwdijrinwdqifafnydpkh6kyq623yjw-home-manager-files.drv' failed with exit code 1;

nix log /nix/store/cgwdijrinwdqifafnydpkh6kyq623yjw-home-manager-files.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447363
