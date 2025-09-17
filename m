From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: floorp-bin (aarch64-linux)
Date: Wed, 17 Sep 2025 01:25:42 +0000
Message-ID: <443626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443626
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Added to my home-manager Flake using the nixGL wrapper.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trace: evaluation warning: `mesa.drivers` is deprecated, use `mesa` instead
error: hash mismatch in fixed-output derivation '/nix/store/7pz00f7ifp4r3s2ins4781vx5f5m8k0n-floorp-linux-aarch64.tar.xz.drv':
        likely URL: https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-aarch64.tar.xz
         specified: sha256-MiG8EpntrPBh8MZqNUNTL9Z+8Lf5mPTEG0x/Bi95aFs=
            got:    sha256-kiz7Bf9A5CAWYTIMah5pCGinV9b6WgWHc6kQ8b0NIBU=
error: 1 dependencies of derivation '/nix/store/5ih4wnvfl62h4bcsrlivdgdyp97yl1lw-floorp-bin-unwrapped-12.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4rbdiy2x0rrizb8z8b5vff1c14m4a2cy-floorp-bin-12.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kv68vdzwsi92ijgs0l3k9z0ccswnfcjz-nixGL-floorp-bin-12.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7zsqpn2wpnyhc6yj3jyn11wcxfy3h7bs-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ni5gmk3mw2brqg6fzwj3l8g2p57vyk2f-mozilla-native-messaging-hosts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22b8ac3v6ip8yd721mka3frswdaxbl8y-home-manager-generation.drv' failed to build
```

### Additional context

It appears that the sha256 sum is wrong or has changed.

### System metadata

warning: Nix search path entry '$HOME/.nix-defexpr/channels${NIX_PATH' does not exist, ignoring
warning: Nix search path entry '+' does not exist, ignoring
warning: Nix search path entry '}$NIX_PATH' does not exist, ignoring
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rl4frygfq157d296sqzpf2ri3rmmn570-nix-info
copying path '/nix/store/rl4frygfq157d296sqzpf2ri3rmmn570-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-400.asahi.fc42.aarch64+16k, Fedora Linux Asahi Remix, 42 (Forty Two [Adams]), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sudoer777/.config/nix/nix.conf:/nix/store/lq08jrbzfyk9ka3j95xqi0wncmram8ql-stylix-kde-config${XDG_CONFIG_DIRS/nix/nix.conf:+/nix/nix.conf:$XDG_CONFIG_DIRS}/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lizh5cfhbhf54wawz901qc9pzikx9q5f-lix-2.93.3/share`
 - nixpkgs: `/nix/store/1xqlsrcmdw26ld0jicx7h5phds5c82mj-source`

### Notify maintainers

@christoph-heiss 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443626
