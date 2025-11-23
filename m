From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picoscope: No GSettings schemas
Date: Sun, 23 Nov 2025 16:44:56 +0000
Message-ID: <464318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464318
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Fails to find GSettings schemas

### Steps to reproduce

1. Use d730708e643cff7aafacdfa5c412f2e5010d8a6f commit or trunk for issue creation day.
2. `nix run .#picoscope`
3. Push "Ok" button
4. Push "Open" on top bar of picoscope window (see screenshot)
5. It freezes and then fails

### Expected behaviour

Opening file picking window

### Screenshots

https://github.com/user-attachments/assets/c4f54cfb-4257-4099-9204-931c192736e2

### Relevant log output
```console
(PicoScope:33914): Gtk-CRITICAL **: 19:35:34.431: gtk_box_pack: assertion '_gtk_widget_get_parent (child) == NULL' failed

(PicoScope:33914): Gtk-CRITICAL **: 19:35:34.628: gtk_widget_realize: assertion 'widget->priv->anchored || GTK_IS_INVISIBLE (widget)' failed

(PicoScope:33914): Gtk-CRITICAL **: 19:35:37.451: gtk_range_get_adjustment: assertion 'GTK_IS_RANGE (range)' failed

(PicoScope:33914): Gtk-CRITICAL **: 19:35:37.451: gtk_range_get_adjustment: assertion 'GTK_IS_RANGE (range)' failed

(PicoScope:33914): Gtk-CRITICAL **: 19:35:39.878: gtk_file_chooser_set_current_name: assertion 'name != NULL' failed

(PicoScope:33914): GLib-GIO-ERROR **: 19:35:39.881: No GSettings schemas are installed on the system
Aborted                    (core dumped) ./result/bin/picoscope
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251111.78fce75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/w01mapvasa2md07w7j186y2iggrvrcgv-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464318
