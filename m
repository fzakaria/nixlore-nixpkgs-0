From: "mathjiajia" <mathjiajia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sniprun: sniprun binary error
Date: Tue, 25 Nov 2025 05:57:04 +0000
Message-ID: <464813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464813
X-GitHub-Login: mathjiajia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

nvim checkhealth
```
sniprun:                                                            1 ⚠️  1 ❌

Installation ~
- ✅ OK Rust toolchain found
- ✅ OK sniprun binary found at /nix/store/i30kqrrs570fcm6mavkgam2rf7ialmjl-sniprun-bin-1.3.20/bin/sniprun
- ⚠️ WARNING Could not send a ping to the sniprun binary - is it present, executable and compatible with your CPU architecture?
- ❌ ERROR sniprun binary incompatible or crash at start
  - ADVICE:
    - Compile sniprun locally, with a clean reinstall and 'bash ./install.sh 1' as post-install command.
```

### Steps to reproduce

install this as a neovim plugin, then open nvim and run checkhealth

### Expected behaviour

checkhealth gives - ✅ OK Sent a ping to the sniprun binary - ✅ OK sniprun binary runs correctly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464813
