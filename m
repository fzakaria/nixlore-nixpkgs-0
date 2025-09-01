From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: Can't copy on wayland (GNOME)
Date: Mon, 01 Sep 2025 02:05:58 +0000
Message-ID: <439041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439041
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Can't copy from the terminal on GNOME Wayland.

### Steps to reproduce

I'm trying to copy in neovim on wayland GNOME with the keycombo: `"+y`
It doesn't copy, instead it shows an error: `clipboard: No provider. Try ":CheckHealth" or ":h clipboard"`
If I use `nix-shell --run neovim -p neovim wl-clipboard` I can copy just fine.
So I think we just have to add wl-clipboard into the wrapper.

Similar how other packages are doing it: https://github.com/NixOS/nixpkgs/blob/3b63f31ef13f96726cd3357391519eee8a91792d/pkgs/applications/misc/rofi-emoji/default.nix#L76

### Expected behaviour

It should copy to my system clipboard

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

@minijackson 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439041
