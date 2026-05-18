From: "Sephster" <Sephster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qbz: Songs not playing
Date: Mon, 18 May 2026 10:18:35 +0000
Message-ID: <521513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521513
X-GitHub-Login: Sephster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

This morning I upgraded to v1.2.12 and can no longer play any tracks.

When I click play on an album, the song states that it is playing but the progress bar never moves from 0:00. I can toggle the play/pause button for the track but it has no effect. No audio is produced.

I ran Qbz from the command line and can see the following error:

[2026-05-18T10:08:16.419Z INFO  qbz_qobuz::client] [CMAF] Starting new session
[2026-05-18T10:08:16.419Z INFO  qbz_player::player] DAC passthrough: false, ALSA Direct: false, CoreAudio exclusive: false
[2026-05-18T10:08:16.419Z INFO  qbz_player::player] Using backend system: PipeWire (device: None, plugin: None)
[2026-05-18T10:08:16.420Z ERROR qbz_player::player] Backend PipeWire is not available on this system
[2026-05-18T10:08:16.420Z ERROR qbz_player::player] ❌ Failed to create stream at 44100Hz: Backend PipeWire is not available on this system

To my knowledge, I've not adjusted any sound options on my OS so am unsure if this is a new requirement.

### Steps to reproduce

Open Qbz and play any song

### Expected behaviour

Songs should play when selected via audio devices

### Screenshots

_No response_

### Relevant log output

```console
[2026-05-18T10:08:16.419Z INFO  qbz_player::player] Audio thread: playing track 288528036 (44100Hz, 2 channels)
[2026-05-18T10:08:16.419Z INFO  qbz_qobuz::client] [CMAF] Starting new session
[2026-05-18T10:08:16.419Z INFO  qbz_player::player] DAC passthrough: false, ALSA Direct: false, CoreAudio exclusive: false
[2026-05-18T10:08:16.419Z INFO  qbz_player::player] Using backend system: PipeWire (device: None, plugin: None)
[2026-05-18T10:08:16.420Z ERROR qbz_player::player] Backend PipeWire is not available on this system
[2026-05-18T10:08:16.420Z ERROR qbz_player::player] ❌ Failed to create stream at 44100Hz: Backend PipeWire is not available on this system
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260514.d7a713c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jf7h05118kz9qrf7ny5mhln8myf2plz1-source`

### Notify maintainers

@felixsinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521513
