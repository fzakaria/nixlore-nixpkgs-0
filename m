From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: activitywatch: error dialog about trayicon
Date: Sat, 03 Jan 2026 22:54:39 +0000
Message-ID: <476730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476730
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I start activitywatch from autostart and always get this error message:

> I couldn't detect any system tray on this system. Either get one or run the ActivityWatch modules from the console.

This is very annoying and make the computer feel broken.

I think this needs to be fixed upstream.

### Steps to reproduce

1. start aw-qt

### Expected behaviour

no errors

### Screenshots

https://github.com/user-attachments/assets/74a2ccb7-aad5-4800-af85-6ce47ae8fc29

### Relevant log output
```console

```
### Additional context

I use Pantheon desktop, which does not support trayicons.

https://github.com/orgs/elementary/discussions/628#discussioncomment-230640

Another user with this issue: https://github.com/jackdbd/nix-config/pull/7#issuecomment-1866212656
Upstream issue: https://github.com/ActivityWatch/activitywatch/issues/258

Recommended workaround: https://docs.activitywatch.net/en/latest/running-on-gnome.html

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.2793.89dbf01df72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/lxfwbq8lv7jwsfbqmr28fmj6v4b8hqnb-nixos-25.11/nixos`

### Notify maintainers

@huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476730
