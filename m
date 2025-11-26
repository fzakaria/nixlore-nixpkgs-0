From: "KamWithK" <KamWithK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grayjay: can't screenshare audio
Date: Wed, 26 Nov 2025 22:11:06 +0000
Message-ID: <465398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465398
X-GitHub-Login: KamWithK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Unlike the Grayjay flatpak, the package from nixos seems to have a weird issue where I can't seem to screenshare it with audio

Not sure what could be going wrong, I tried the FHSE env Nix shell too without any luck

### Steps to reproduce

Add nix package to your config, run Grayjay and open a video and then screenshare on Discord

### Expected behaviour

Friends should be able to hear audio

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Unrelated to this but the package also seems to start in tiled mode unlike the flatpak or FHSE env for some reason

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`
```

### Notify maintainers

@samfundev 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465398
