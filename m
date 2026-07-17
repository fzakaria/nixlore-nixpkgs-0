From: "kakapt" <kakapt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: Failed to load libxkbcommon.xkb_keysym_from_name with error: Failed to find libxkbcommon
Date: Fri, 17 Jul 2026 03:56:47 +0000
Message-ID: <542805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542805
X-GitHub-Login: kakapt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With this kitty config:
```
map XF86Copy copy_to_clipboard
map XF86Paste paste_from_clipboard
```
I got the following error from kitty when I press `XF86Copy` or `XF86Paste` on my keyboard:
```
Failed to load libxkbcommon.xkb_keysym_from_name with error: Failed to find libxkbcommon
[0.047] Shortcut: XF86Copy has unknown key, ignoring
[0.047] Shortcut: XF86Paste has unknown key, ignoring
```
### Steps to reproduce

1. Launch kitty with `kitty -c kitty.conf` where `kitty.conf` content is:
```
map XF86Copy copy_to_clipboard
map XF86Paste paste_from_clipboard
```
2. Press `XF86Copy` on newly spawned kitty instance and observe the error log

### Expected behaviour

Kitty should be able to delect libxkbcommon lib

### Screenshots

https://github.com/user-attachments/assets/d371c72a-1e42-4b4e-afc8-29bac164a154

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@leiserfg @kashw2 @Luflosi @rvolosatovs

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542805
