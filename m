From: "joao-pedro-braz" <joao-pedro-braz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: Error no decoder found for audio/mp4a-latm
Date: Tue, 31 Mar 2026 19:07:34 +0000
Message-ID: <505426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505426
X-GitHub-Login: joao-pedro-braz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm unable to watch livestreams on Youtube through firefoxpwa because it can't find a decoder for AAC.

### Steps to reproduce

1. Create a YouTube PWA;
2. Try to open a livestream;
3. The video playback fails with the message "Your browser can't play this video." being shown by the YouTube player.

### Expected behaviour

Firefox installed from `programs.firefox` is able to play the same videos, I expect firefoxpwa to be too.

### Screenshots

YouTube player error:
https://github.com/user-attachments/assets/5c4fc1ba-4d99-4ac7-b9b8-be8a24d0160d

about:support
https://github.com/user-attachments/assets/baddad7c-2d28-4c19-b30d-e507b1da52ab

### Relevant log output
```console
[Child 513902, MediaDecoderStateMachine #1] WARNING: Decoder=7f67f10e3b00 Decode error: NS_ERROR_DOM_MEDIA_FATAL_ERR (0x806e0005) - Error no decoder found for audio/mp4a-latm: file /build/firefox-149.0/dom/media/MediaDecoderStateMachineBase.cpp:168
[Child 513902, MediaDecoderStateMachine #1] WARNING: Decoder=7f67ed5bf300 Decode error: NS_ERROR_DOM_MEDIA_FATAL_ERR (0x806e0005) - Error no decoder found for audio/mp4a-latm: file /build/firefox-149.0/dom/media/MediaDecoderStateMachineBase.cpp:168
[Child 513902, MediaDecoderStateMachine #1] WARNING: Decoder=7f67ed5c1d00 Decode error: NS_ERROR_DOM_MEDIA_FATAL_ERR (0x806e0005) - Error no decoder found for audio/mp4a-latm: file /build/firefox-149.0/dom/media/MediaDecoderStateMachineBase.cpp:168
[Child 513902, MediaDecoderStateMachine #1] WARNING: Decoder=7f67ed5bf600 Decode error: NS_ERROR_DOM_MEDIA_FATAL_ERR (0x806e0005) - Error no decoder found for audio/mp4a-latm: file /build/firefox-149.0/dom/media/MediaDecoderStateMachineBase.cpp:168
libva info: VA-API version 1.23.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_23
libva info: va_openDriver() returns 0
```
### Additional context

I'm using home-manager with flakes, in case it's relevant.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10-cachyos, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@camillemndn @pasqui23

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505426
