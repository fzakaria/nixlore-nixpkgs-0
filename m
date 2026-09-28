From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freerdp: Regression in 3.32.0
Date: Mon, 28 Sep 2026 07:53:56 +0000
Message-ID: <567767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567767
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

There seems to be a regression in the latest release of freerdp (3.32.0).
I think the issues I am facing (See steps to reproduce) are those reported here:
https://github.com/FreeRDP/FreeRDP/issues/13486

I rolled back freerdp to 3.31.1 on my system and then it worked again.
Not sure, when a new release will be made upstream.
It seems to be already fixed and merged upstream.

### Steps to reproduce

1) Try to copy a file (30MB) from the linux host to the remote windows machine via shared directory -> windows explorer reports copy successful but file is corrupted / empty(?). Tried a zip file and it could not be opened on windows.

2) Copy a large text file on windows to the clipboard -> Disconnect and after a few seconds Remmina reconnects.

### Expected behaviour

Fileshare and Clipboard functioning as in 3.31.1

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.19800101.e158d9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/0sz56kl87sha5q7lc4fb4vxjlwj45awf-source`

### Notify maintainers

@cizra @DeimElias @SuperSandro2000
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
GitHub: https://github.com/NixOS/nixpkgs/issues/567767
