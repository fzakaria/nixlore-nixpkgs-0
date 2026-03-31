From: "jiannmeng" <jiannmeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: frequent electron-unwrapped errors
Date: Tue, 31 Mar 2026 15:52:24 +0000
Message-ID: <505385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505385
X-GitHub-Login: jiannmeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Electron-related error frequently occurs, showing up in KDE Plasma notifications.

### Steps to reproduce

Leave bitwarden-desktop running, minimized in system tray. Error occurs fairly frequently (estimate: once every 30 mins?).

### Expected behaviour

No electron error should be occurring.

### Screenshots

_No response_

### Relevant log output

```console
Error that appears in KDE Plasma notification:

/nix/store/9xkqws2kwp9zra0wycnm23mgrdqxdshb-electron-unwrapped-39.8.2/libexec/electron/electron (part of Bitwarden) has encountered a fatal error and was closed.


Pressing "details" opens up the Crashed Processes Viewer:

           PID: 61432 (electron)
           UID: 1000 (---)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Tue 2026-03-31 23:37:42 +08 (4min 29s ago)
  Command Line: /nix/store/9xkqws2kwp9zra0wycnm23mgrdqxdshb-electron-unwrapped-39.8.2/libexec/electron/electron --type=zygote
    Executable: /nix/store/9xkqws2kwp9zra0wycnm23mgrdqxdshb-electron-unwrapped-39.8.2/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-bitwarden@10f3b27d37134875ae3c625d4beb2be6.service
          Unit: user@1000.service
     User Unit: app-bitwarden@10f3b27d37134875ae3c625d4beb2be6.service
         Slice: user-1000.slice
     Owner UID: 1000 (---)
       Boot ID: 82a403dc687d49afb4f57e7ed77ad9d3
    Machine ID: aa31bef92d0749af97cbed6691b3dcc2
      Hostname: ---
       Storage: /var/lib/systemd/coredump/core.electron.1000.82a403dc687d49afb4f57e7ed77ad9d3.61432.1774971462000000.zst (truncated)
  Size on Disk: 16.6M
       Message: Process 61432 (electron) of user 1000 dumped core.
                
                Stack trace of thread 5:
                #0  0x000055736f3a12f5 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```

### Additional context

Bitwarden-desktop continues running in the background despite the error.

Bitwarden version: 2026.2.1

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@amarshall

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505385
