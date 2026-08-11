From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: unable to login to server
Date: Tue, 11 Aug 2026 19:17:20 +0000
Message-ID: <551583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551583
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to connect to a server, it does not open the browser to connect to the application. The last version worked. Also, the screen is light instead of matching the theme. Could be some other changes made that is causing this issue.

The workaround is to run with `QML_DISABLE_DISK_CACHE=1 nextcloud`. That or remove the `~/.cache/Nextcloud/qmlcache` directory.

### Steps to reproduce

1. Remove account if you are already logged in (or backup `~/.config/Nextcloud`)
2. Try to connect to the server and open browser
3. No browser connection

### Expected behaviour

Should be able to open the webpage to connect to Nextcloud.

### Screenshots

https://github.com/user-attachments/assets/a1c1af20-9fd4-48a7-bc0e-1e3575fe4e8d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

### Notify maintainers

@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551583
