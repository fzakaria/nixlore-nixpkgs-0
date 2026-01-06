From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter-textobjects: loop or previous error loading module 'nvim-treesitter-textobjects'
Date: Tue, 06 Jan 2026 12:22:46 +0000
Message-ID: <477425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477425
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Package fails to build

### Steps to reproduce

1. Include the package in your nvim configuration
2. Build it

### Expected behaviour

Package builds

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/bsx96qwhly3z6b62pdv46j2vqjdnxmdk-vimplugin-nvim-treesitter-textobjects-0-unstable-2025-10-31.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/msn96bhaymfsh4pphz2y0rbr80yfgisq-vimplugin-nvim-treesitter-textobjects-0-unstable-2025-10-31
       Last 25 log lines:
       > stack traceback:
       >         [C]: in function 'require'
       >      [string ":lua"]:1: in main chunk
       > E5108: Error executing lua [string ":lua"]:1: loop or previous error loading module 'nvim-treesitter-textobjects'
       > stack traceback:
       >     [C]: in function 'require'
       >      [string ":lua"]:1: in main chunk
       > Entering Ex mode.  Type "visual" to go to Normal mode.
       > :Failed to require module: nvim-treesitter-textobjects
       >
       > ======================================================
       > No successful require checks.
       >
       > Require check failed for the following modules:
       >   - nvim-treesitter.textobjects.lsp_interop
       >   - nvim-treesitter.textobjects.shared
       >   - nvim-treesitter.textobjects.repeatable_move
       >   - nvim-treesitter.textobjects.select
       >   - nvim-treesitter.textobjects.move
       >   - nvim-treesitter.textobjects.swap
       >   - nvim-treesitter.textobjects.attach
       >   - nvim-treesitter-textobjects
       >
       > Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
       > ======================================================
       For full logs, run:
         nix log /nix/store/bsx96qwhly3z6b62pdv46j2vqjdnxmdk-vimplugin-nvim-treesitter-textobjects-0-unstable-2025-10-31.drv
error: Cannot build '/nix/store/37gzbd22c4ary2hwrqqdx4abnxr5wrm7-neovim-0.11.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a0lxj75d8mm5fzdgazsklqk856rvz52y-neovim-0.11.5
```

### Additional context

The configuration I use

https://forgejo.stefka.eu/jiriks74/nvim.nix/src/commit/abea4c087f8adf9e472d4de5520cf0aea41ad8a4/nix/neovim-overlay.nix#L93

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/477425
