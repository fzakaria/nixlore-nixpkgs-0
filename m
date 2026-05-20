From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: peertube: cannot install plugins, missing pnpm
Date: Wed, 20 May 2026 21:39:56 +0000
Message-ID: <522392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522392
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Cannot install plugins to PeerTube.

### Steps to reproduce

1. Configure NixOS with peertube --> https://wiki.nixos.org/wiki/PeerTube#Installation
2. Attempt to install a plugin from the PeerTube web admin settings --> https://docs.joinpeertube.org/admin/customize-instance#install-a-plugin

### Expected behaviour

Can install plugin

### Screenshots

_No response_

### Relevant log output
```console
[vid.amherstwingchun.club:443] 2026-05-20 16:20:35.845 info: Installing plugin peertube-plugin-auto-mute.
[vid.amherstwingchun.club:443] 2026-05-20 16:20:36.368 error: Cannot install plugin peertube-plugin-auto-mute, removing it... {
  "err": {
    "err": {
      "stack": "Error: Command failed: pnpm add peertube-plugin-auto-mute@0.0.8\n/bin/sh: line 1: pnpm: command not found\n\n    at genericNodeError (node:internal/errors:985:15)\n    at wrappedFn (node:internal/errors:539:14)\n    at ChildProcess.exithandler (node:child_process:417:12)\n    at ChildProcess.emit (node:events:508:28)\n    at m
aybeClose (node:internal/child_process:1100:16)\n    at Socket.<anonymous> (node:internal/child_process:457:11)\n    at Socket.emit (node:events:508:28)\n    at Pipe.<anonymous> (node:net:346:12)",
      "message": "Command failed: pnpm add peertube-plugin-auto-mute@0.0.8\n/bin/sh: line 1: pnpm: command not found\n",
      "code": 127,
      "killed": false,
      "signal": null,
      "cmd": "pnpm add peertube-plugin-auto-mute@0.0.8"
    },
    "stdout": "",
    "stderr": "/bin/sh: line 1: pnpm: command not found\n"
  }
}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@immae @Izorkin @stevenroose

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522392
