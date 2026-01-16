From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.codediff-nvim: Issues with libvscode
Date: Fri, 16 Jan 2026 08:18:02 +0000
Message-ID: <480629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480629
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Starting neovim with [vimPlugins.codediff-nvim](https://search.nixos.org/packages?channel=unstable&query=codediff) results in this error message:
```
libvscode-diff (manual build) found at: /nix/store/hba5kkkv4mxrxnnlxvnxjkmbszp1azhz-mnw-configDir/pack/mnw/opt/codediff.nvim/libvscode_diff.so
System libgomp.so.1 not found, downloading...
Downloading libgomp from: https://github.com/esmuellert/vscode-diff.nvim/releases/download/v2.9.1/libgomp_linux_x64_2.9.1.so.1
Failed to download libgomp: Download failed: curl: (23) client returned ERROR on write of 16375 bytes

Plugin may not work without libgomp installed on your system
```
The plugin seems to actually work still.

### Steps to reproduce

I am using nvf, this is the relevant config:

programs.nvf.settings.config.vim.startPlugins = [ pkgs.vimPlugins.codediff-nvim ];

Restart neovim after rebuild, error message appears.

### Expected behaviour

No error about missing libs should appear

### Screenshots

https://github.com/user-attachments/assets/00f3873f-7405-424b-9648-1995c02951ba

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480629
