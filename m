From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird: Crashed on Empty Trash of IMAP account
Date: Mon, 24 Aug 2026 14:14:55 +0000
Message-ID: <556085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556085
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Crashed when selecting "Empty Trash" for an IMAP

OK going to paste the first half of the log message here, and the second half in the logs spot…


### Steps to reproduce

In an account connected via IMAP, right click on Trash, choose "Empty Trash"

NOTE: Worked for me, did not crash, when doing it again.

### Expected behaviour

Shows "Delete all messages and subfolders in the Trash folder?" dialog, then empties trash, and does not crash.

### Screenshots

_No response_

### Relevant log output

```console
Aug 24 09:47:09 nixos plasmashell[1741]: The backend got an unknown wallpaper provider type. The wallpaper will now fall back to the default. Please check your wallpaper configuration!
Aug 24 09:47:14 nixos systemd[1]: dbus-:1.3-org.kde.powerdevil.backlighthelper@268.service: Deactivated successfully.
Aug 24 09:47:26 nixos kwin_wayland_wrapper[1607]: error in client communication (pid 323021)
Aug 24 09:47:26 nixos thunderbird[323021]: Crash Annotation GraphicsCriticalError: |[0][GFX1-]: (kde) Wayland protocol error: wl_fixes#58: error 0: the given registry did not announce global 78
Aug 24 09:47:26 nixos thunderbird[323021]:  (t=84642.5) [GFX1-]: (kde) Wayland protocol error: wl_fixes#58: error 0: the given registry did not announce global 78
Aug 24 09:47:26 nixos systemd-coredump[667207]: Process 323021 (.thunderbird-wr) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Aug 24 09:47:26 nixos systemd[1]: Started Process Core Dump (PID 667207/UID 0).
Aug 24 09:47:26 nixos systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Aug 24 09:47:36 nixos systemd-coredump[667208]: [🡕] Process 323021 (.thunderbird-wr) of user 1000 dumped core.
                                   
             
(GitHub will not let me upload log messages even split up)
```

### Additional context

Since the latest NixOS + packages update a couple days ago, both Thunderbird and Firefox, and also an electron-based program Logseq, have crashed "for no reason" during a trivial normal interaction.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11pre1057499.b47ad65d73ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-25.05, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/store/4jnnysmn3mpb7ndi3i71zlc0qj73srkc-nixos-25.05/nixos`


### Notify maintainers

@booxter @lovesegfault @nbp @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556085
