From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: cannot login
Date: Mon, 09 Mar 2026 18:39:21 +0000
Message-ID: <498307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498307
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to login through google account the browser cannot connect to `localhost:13618`. When I log in though bambu cloud account, then nothing happens

### Steps to reproduce

1. Install `bambu-studio`
2. Log in through google account or bambu cloud account
3. Аfter entering the password and email address, when I click on login/register, a login window pops up, but when I click Continue to Bambu Studio, nothing happens

### Expected behaviour

I should log in into account

### Screenshots

https://github.com/user-attachments/assets/5bb95915-05e1-44b8-8e28-5b20c8fb6228

### Relevant log output
```console
[2026-03-09 21:27:38.306643] [0x00007f33585d19c0] [trace]   Initializing StaticPrintConfigs

(bambu-studio:67423): Gtk-WARNING **: 21:27:38.751: Theme parsing error: gtk.css:1048:16: 'border-spacing' is not a valid property name

(bambu-studio:67423): Gtk-CRITICAL **: 21:27:40.606: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:67423): Gtk-CRITICAL **: 21:27:40.611: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:67423): Gtk-CRITICAL **: 21:27:40.611: gtk_window_resize: assertion 'width > 0' failed
1. lo    : 127.0.0.1
2. eno1  : 192.168.0.106
3. docker0: 172.17.0.1

Error: Failed to open Wayland display, fallback to X11. WAYLAND_DISPLAY='wayland-1' DISPLAY=':0'
```
### Additional context

When I use flatpack all works well. Also I use AmneziaVPN and when I turn it on, the google auth says that cannot login instead of  error on `localhost:13618`
https://github.com/NixOS/nixpkgs/issues/498311

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

@zhaofengli @dsluijk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498307
