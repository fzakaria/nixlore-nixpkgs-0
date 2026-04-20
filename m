From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: connect button not displayed
Date: Mon, 20 Apr 2026 18:42:11 +0000
Message-ID: <511827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511827
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

on main (home) window not render button "connect"

other window render correct

application  connect to server correct

can be controlled via tray (connect, discontect)

see attached screenshot.

### Steps to reproduce

after update

There are no exact steps, if it is reproduced, it is constant.

### Expected behaviour

window with connect button and server connections.

https://github.com/user-attachments/assets/7ead9420-447b-4347-b8aa-34c89ac98aaa

### Screenshots

https://github.com/user-attachments/assets/fc965e74-52bc-42d5-ad22-2afa4bddaa44

### Relevant log output
```console

```
### Additional context

workaround to fix
```
rm -rf ~/.cache/AmneziaVPN.ORG/
# or mv -f ~/.cache/AmneziaVPN.ORG/ ~/.cache/AmneziaVPN.ORG.backup
```
### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05pre980183.4bd9165a9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/ianzvm1dlg3vaj64m39j9r1ha89ksdqy-nixos/nixos`
```
### Notify maintainers

@sund3RRR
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
GitHub: https://github.com/NixOS/nixpkgs/issues/511827
