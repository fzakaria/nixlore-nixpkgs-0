From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus: 100% cpu usage after upgrading to 49.1 from 25.11-beta
Date: Sun, 30 Nov 2025 12:09:48 +0000
Message-ID: <466548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466548
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Hi!
I decided to try/test nixos 25.11-beta. Everything runs fine for me except for nautilus.

I use it from wayland with Niri as my compositor.

After opening the first window of nautilus it begins to use one of my cpu-cores at 100% to the point where I can't interact with it and I have to kill the process due to how slow it is.

If I open it from a console it is flooded with this message:

`(org.gnome.Nautilus:400736): Gtk-WARNING **: 13:02:14.354: While adding page: duplicate child name in GtkStack: whatever`

this behaviour doesn't happen with nautilus 48.x from nixos 25.05.

I manage my system with flakes.

### Steps to reproduce

Install nautilus from upcoming nixos-25.11 and run it.

### Expected behaviour

Work without consuming 100% cpu usage.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251129.9561691`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/cz5w8pifhg0srsqggxhhk6dp2j1zk01r-source`

### Notify maintainers

@bobby285271
@dasj19
@hedning
@jtojnar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/466548
