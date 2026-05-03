From: "xiaot-evo" <xiaot-evo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_ly_1.3.2_=E2=86=92_1.4.0?=
Date: Sun, 03 May 2026 05:08:20 +0000
Message-ID: <516036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516036
X-GitHub-Login: xiaot-evo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

ly

### Upstream version

1.4.0

### Nixpkgs version

1.3.2

### Changelog

Without further ado, here is the list of all (other) changes included in this release:      Updated the Swedish, Bulgarian and French translations     Fixed a potential use-after-free error after crawling sessions     Updated termbox2     Added support for alignments and negative offsets in .dur animations     Added a Fairy Glade logo as the default .dur animation (massive thanks @hynak !!)     Credited Kawaii-Ash (now @AshAmetrine) in the README for all the work they've done in making Ly v1.0.0 possible     Added global log timestamp, severity & category     Improved authentication logging, there should now be more logs     Added a shell script (by default installed to /etc/ly/startup.sh) showing how to change TTY colors         Note that it is not installed if installing Ly with zig build installnoconf     Added basic KMSCON support         This allows for true 32-bit color (see what I did there? :D) support in the TTY! You can thus enjoy your animations in all of their colorful glory!         Currently, only a systemd service is offered as ly-kmsconvt@.service. The syntax is otherwise the same as for the traditional systemd service.         With that said, this is currently a WIP but it can be used to log in to most sessions (though X11 sessions may have some issues), the bulk of the issues are mostly cosmetic (e.g. numlock & capslock state not working).     The current used VT is now logged in the global log file     Removed a superfluous comma in custom-sessions/README     String lengths are now properly calculated in places where they weren't, particularly when using non-Latin alphabet locales     Screen resizes are now better and more quickly handled     More advanced keybindings are now supported (such as Ctrl+Alt+G)     Renamed config.min_refresh_delta to config.animation_frame_delay     Added Kurdish and Esperanto translations     Added widget display names in some logs in the global log file     Fixed incorrect animation deinitialisation when the timeout occurs     Improved README (a classic I must say...)     Added a keybind to toggle password visibility     The -quiet argument for the X.org server is now mentioned in the config     Added the Xauthority file as an argument when launching the X.org server     Added custom command & label support         Complete documentation on how to use this feature can be found in the config file, but in a nutshell, it allows adding custom keybinds that execute user-defined commands for the former, and for the latter, simply executing custom commands and showing its outputs in the UI     The config.waylandsessions and config.xsessions options can now be set to null if not used     Added config.show_tty to display the active TTY in the top-right corner of the UI     Added config.shell to toggle the visibility of the built-in shell session     Made logging in & out more reliable, particularly with X11 sessions

### Additional context

_No response_

### Notify maintainers

@zacharyarnaise
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516036
