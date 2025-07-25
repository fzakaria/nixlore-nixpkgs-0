From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Fri, 25 Jul 2025 19:34:21 +0000
Message-ID: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running zoom-us silently fails without opening a window. It seems to be a regression from whatever is running in nixos-25.05, since both
* cherrypicking nixos-unstable zoom
* changing my entire system to build off nixos-unstable

cause the issue.


In addition, (the following statements pertain to the nixos-25.05 version), I've been experiencing various audio issues from my microphone not working to my speakers not working. When opening the dialogue in zoom for audio settings, the entire app would freeze for long periods of time. My suspicion is that all of these issues are connected, and zoom has some wider issue with pipewire.

### Steps to reproduce

NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/nixos-unstable#zoom-us

### Expected behaviour

Zoom runs normally

### Screenshots

_No response_

### Relevant log output

```console
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 3531 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 3621 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 4666 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 13184 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 13739 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 13901 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 13969 
Can't load/home/jade/.config/zoomus.conf
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
ZoomLauncher started.
Zoom path is: /opt/zoom
cmd line: 
Start subprocess: /opt/zoom/zoom sucessfully,  process pid: 14390 
No PulseAudio daemon running, or not running as session daemon.
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
Client: Breakpad is using Single Client Mode! client fd = -1
Cannot mix incompatible Qt library (5.15.17) with this library (5.15.18)
No PulseAudio daemon running, or not running as session daemon.
zoom was exited due to a handled signal: 6 
ZoomLauncher exit.
```

### Additional context

I suspect the issue is related to either pipewire or sway based on the logs. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jade/.config/nix/nix.conf:/home/jade/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jade/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jade/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jade/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bkdn636k5fqvvfagnwn5bxda2r5nv7ga-lix-2.91.3/share`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`

### Notify maintainers

@philiptaron @ryan4yin @Yarny0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428434
