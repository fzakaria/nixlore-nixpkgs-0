From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mixxx: crashes when opened
Date: Wed, 05 Aug 2026 19:17:28 +0000
Message-ID: <549635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549635
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Mixxx crashes immediately, doesn't start.

### Steps to reproduce

1. Install Mixxx from nixpkgs stable
2. Start Mixxx

### Expected behaviour

Starts and works.

### Screenshots

_No response_

### Relevant log output

```console
warning [Main] Failed to load "mixxx" translations for locale "en_DK" from "/nix/store/p68dl9zyz97lsg0p0nzz69p00bv0slnd-mixxx-2.5.6/share/mixxx/translations/"
warning [Main] faad2::LibLoader - Failed to load  QList("libfaad.so.2", "libfaad.so") ,  "Cannot load library libfaad.so: libfaad.so: cannot open shared object file: No such file or directory"
warning [Main] SoundSourceProviderRegistry - SoundSource provider "Nero FAAD2" does not support any file extensions
warning [Main] SoundSourceProxy - Failed to register SoundSource provider "Nero FAAD2"
ALSA lib pcm_dsnoop.c:572:(snd_pcm_dsnoop_open) [error.pcm] unable to open slave
ALSA lib pcm_dmix.c:1000:(snd_pcm_dmix_open) [error.pcm] unable to open slave
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) [error.pcm] Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) [error.pcm] Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) [error.pcm] Unknown PCM cards.pcm.side
ALSA lib pcm_dmix.c:1000:(snd_pcm_dmix_open) [error.pcm] unable to open slave
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock

(mixxx:30497): GLib-GIO-ERROR **: 19:04:47.456: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Aborted                    (core dumped) mixxx
```

### Additional context

The flatpak works fine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2-zen1, NixOS, 26.05 (Yarara), 26.05.4808.569d57850992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/balint/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/balint/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/balint/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/balint/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/balint/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/35n28jm8s02fw1acvvy0jrrk2krvq5z9-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1v5w96pxinsffs64jfyrsms3rjwqn8qq-lix-2.94.2/share`
 - nixpkgs: `/home/balint/.nix-defexpr/channels/nixpkgs`


### Notify maintainers

@benley 
@bfortz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549635
