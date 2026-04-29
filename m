From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dorion: WebRTC is not enabled
Date: Wed, 29 Apr 2026 14:51:23 +0000
Message-ID: <514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514751
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

WebRTC is not enabled for Dorion, making it unable to connect to voice channels

### Steps to reproduce

1. Launch Dorion
2. Try to connect to a voice channel
3. Observe it is permanently stuck at the "RTC Connecting" step

### Expected behaviour

Ability to connect to voice channels through an enabled WebRTC support

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

WebRTC support is [reportedly behind a build-time feature flag](https://github.com/SpikeHD/Dorion#user-content-fn-3-f85ce9e849eeaf3a309362f6465b561f)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.18.1) 2.33.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/whrsqnr6cimrjym384f4v8h081s41ngj-source`

### Notify maintainers

@nyabinary @Aleksanaa @griffi-gh @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514751
