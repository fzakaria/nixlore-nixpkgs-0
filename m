From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cage: fails to start mythtv
Date: Sat, 06 Dec 2025 09:03:13 +0000
Message-ID: <468366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468366
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After upgrading from 25.05 to 25.11 my cage instances, configured with services.cage fail to start.

Example is starting mythtv frontend. It loooks like mythtv is the same version in both 25.05 and 25.11.

Plan to investigate more, time permitting.

Have downgraded back to 25.05 and it is working again.

### Steps to reproduce

Have working cage instance on 25.05 and upgrade to 25.11.

### Expected behaviour

Cage should start as before.

### Screenshots

_No response_

### Relevant log output

```console
Dec 06 19:37:36 minithink systemd[1]: Started cage-tty1.service.
Dec 06 19:37:36 minithink (cage)[776]: pam_unix(cage:session): session opened for user mythtv-frontend(uid=1003) by mythtv-frontend(uid=0)
Dec 06 19:37:45 minithink systemd[1]: cage-tty1.service: Main process exited, code=dumped, status=6/ABRT
Dec 06 19:37:45 minithink systemd[1]: cage-tty1.service: Failed with result 'core-dump'.
Dec 06 19:37:45 minithink systemd[1]: cage-tty1.service: Consumed 12ms CPU time, 4.7M memory peak, 2.5M read from disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`

(after downgrading)

### Notify maintainers

No maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468366
