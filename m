From: "alaestor" <alaestor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Wed, 10 Dec 2025 23:14:07 +0000
Message-ID: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740
X-GitHub-Login: alaestor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

ALVR starts fine, but trying to use it results in the following error messages:

> Failed to create VAAPI encoder: filter_in creation failed: Invalid argument
> Please make sure you have installed VAAPI runtime

> Encoder: Setting BufferSourceContext.pix_fmt to a HW format requires hw_frames_ctx to be non-NULL!


### Steps to reproduce

1. Run ALVR
2. Try to connect from a HMD (Quest 3 in my case)
3. Witness visual artifacts as the connection dies and receive errors on the desktop

### Expected behaviour

It doesn't error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Was first reported upstream https://github.com/alvr-org/ALVR/issues/3134

ALVR version 20.14.1 on 25.11/unstable appears to have this behavior. Reproduced with various kernels including default. 20.13.0 on 25.05 seemed to work fine for me.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-cachyos, NixOS, 26.05 (Yarara), 26.05.20251208.addf7cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`
```
Note: I also tried 25.11 stable as well as the latest 6.18.0 kernel from nixpkgs 

### Notify maintainers

@LuNeder 
@jopejoe1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469740
