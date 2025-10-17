From: "retblast" <retblast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neochat: Only opens from a terminal
Date: Fri, 17 Oct 2025 01:54:36 +0000
Message-ID: <452789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452789
X-GitHub-Login: retblast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I just try to open it normally, doesn't work. I open it from the terminal, works. I'm on KDE.

### Steps to reproduce

1. Try top open Neochat
2. Fails
3. Try to open it from the terminal
4. works

### Expected behaviour

Neochat launches just fine from the system menu or krunner.

### Screenshots

_No response_

### Relevant log output

```console
Oct 16 20:53:19 Taihou dbus-daemon[2088]: [session uid=1000 pid=2088] Successfully activated service 'org.kde.neochat'
Oct 16 20:53:19 Taihou neochat[9979]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Oct 16 20:53:19 Taihou neochat[9979]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Oct 16 20:53:19 Taihou neochat[9979]: qt.dbus.integration: Could not find slot FakeRunner::Teardown
Oct 16 20:53:21 Taihou dbus-daemon[2088]: [session uid=1000 pid=2088] Activating service name='org.kde.neochat' requested by ':1.22' (uid=1000 pid=2622 comm="/nix/store/xsr731al807aqvc>
Oct 16 20:53:21 Taihou systemd[2028]: Started NeoChat - Matrix Client.
Oct 16 20:53:21 Taihou neochat[10001]: qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
Oct 16 20:53:21 Taihou neochat[10001]: qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
Oct 16 20:53:21 Taihou neochat[10002]: qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
Oct 16 20:53:21 Taihou neochat[10002]: qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
Oct 16 20:53:21 Taihou dbus-daemon[2088]: [session uid=1000 pid=2088] Successfully activated service 'org.kde.neochat'
Oct 16 20:53:21 Taihou neochat[10001]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Oct 16 20:53:21 Taihou neochat[10001]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Oct 16 20:53:21 Taihou neochat[10001]: qt.dbus.integration: Could not find slot FakeRunner::Teardown
Oct 16 20:53:21 Taihou neochat[10002]: QThreadStorage: entry 8 destroyed before end of thread 0x23e4f4c0
Oct 16 20:53:21 Taihou neochat[10002]: QThreadStorage: entry 4 destroyed before end of thread 0x23e4f4c0
Oct 16 20:53:21 Taihou neochat[10002]: QThreadStorage: entry 3 destroyed before end of thread 0x23e4f4c0
lines 975-1013/1013 (END)
```

### Additional context

I sometimes managed to get it to open, but trying to reopen it doesn't work.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`


### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel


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
GitHub: https://github.com/NixOS/nixpkgs/issues/452789
