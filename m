From: "chrispouliot" <chrispouliot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome: Gnome 49 App Rendering Issues
Date: Sun, 23 Nov 2025 01:09:41 +0000
Message-ID: <464152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464152
X-GitHub-Login: chrispouliot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After a recent update on 25.11 Unstable, a lot of my GTK/Gnome apps are having weird rendering artifacts and animation issues. I wasn't sure if this was a Gnome or a GTK issue, or a NixOS issue at all, but I can't find a similar bug reports in other projects so I thought I would try here. I only see the issue in what seems to be GTK apps and it only started over the last day or two with updating to latest Gnome 49. I am using the Intel Xe drivers.

Opening an app such as Mission Center will display animations incorrectly, will often have symbols and boxes instead of text, and seems to have artifacts appearing and disappearing. Nautilus shows the same behaviour, with the entire window flashing and strange squares appearing around its borders. This is also present in the screenshot preview app that is default in Gnome, with the borders of the window flashing and a purple box appearing at random around the edges. It seems to be in a lot of GTK apps. This was not present before the last couple of days, and I have been keeping 25.11 up to date pretty regularly.

### Steps to reproduce

Be on Gnome 49 and Nixos 25.11 Unstable. Open a GTK app. The app will have animation issues, flashing, symbols and boxes.

### Expected behaviour

There should be no animation issues, flashing, and symbols/boxes instead of text in GTK apps.

### Screenshots

https://github.com/user-attachments/assets/eed43866-2c98-411a-ba86-5893f7d89abc

### Relevant log output
```console
I did not see any errors in journalctl, not sure what to search for relating to generic GTK rendering issues
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251120.117cc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source`

Intel 226V, Arc 130V Lunar Lake, Xe driver

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464152
