From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.lualine-nvim
Date: Wed, 26 Nov 2025 02:31:14 +0000
Message-ID: <465125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465125
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Steps to reproduce

1. nix build nixpkgs/nixos-25.11#vimPlugins.lualine-nvim

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314955527

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/yg979k4zqpkizpis2cwzcj87647iw4ds-lualine.nvim-scm-1.rockspec.drv':
         specified: sha256-IkQHHmdZh6957qiQTYJSXN7yOWjxJzZMhq6An79yBo4=
            got:    sha256-+ru34zasfJCJOS0z38RnqE2wMGeLfw2GIB/guy1RmAU=
error: 1 dependencies of derivation '/nix/store/mxhyx8mk14ysnpiglm1cdffcbg9039w8-vimplugin-luajit2.1-lualine.nvim-scm-1-unstable-scm-1.drv' failed to build
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465125
