From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.anthropic.claude-code: error "NixOS cannot run dynamically linked executables"
Date: Fri, 24 Apr 2026 13:33:22 +0000
Message-ID: <513077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513077
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I do anything with Claude in vscode, I get the following errors in its output:

```
2026-04-24 15:27:11.102 [info] From claude: Could not start dynamically linked executable: /home/turion/.vscode/extensions/anthropic.claude-code-2.1.119-linux-x64/resources/native-binary/claude
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

2026-04-24 15:27:11.102 [info] Closing Claude on channel: zoakine74a
2026-04-24 15:27:11.102 [error] Error spawning Claude (on channel zoakine74a): Error: Claude Code process exited with code 127
```

### Steps to reproduce

* Log in to claude via cli
* Start vscode
* Open claude

### Expected behaviour

It works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.20260421.10e7ad5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/turion/.config/nix/nix.conf:/nix/store/ma4gchq646mkkyh38a63kwfssgwhq7z6-plasma-workspace-6.5.6/etc/xdg/nix/nix.conf:/nix/store/6clc7pl6b3l4d5smwx4bkwnp59s9zx05-kglobalacceld-6.5.6/etc/xdg/nix/nix.conf:/nix/store/1aqmfdh493dgvsy9h37kph1giir8vmq8-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/turion/.config/kdedefaults/nix/nix.conf:/nix/store/ma4gchq646mkkyh38a63kwfssgwhq7z6-plasma-workspace-6.5.6/etc/xdg/nix/nix.conf:/nix/store/6clc7pl6b3l4d5smwx4bkwnp59s9zx05-kglobalacceld-6.5.6/etc/xdg/nix/nix.conf:/nix/store/1aqmfdh493dgvsy9h37kph1giir8vmq8-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/turion/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/turion/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/turion/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/turion/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ny3vrkr5f85mbjsnj7i6r30n0prmp6xc-lix-2.94.1/share`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`

### Notify maintainers

@xiaoxiangmoe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513077
