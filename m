From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Sun, 30 Nov 2025 13:16:36 +0000
Message-ID: <466563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466563
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When VirtualBox tries to open a file-chooser dialog on GNOME, it crashes with an error like this in console:

```
(VirtualBox:36315): GLib-GIO-ERROR **: 20:56:16.599: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Steps to reproduce

1. Launch VirtualBox
2. Try to open a file-chooser, e.g. import VM from local filesystem
3. VirtualBox crashes

### Expected behaviour

VirtualBox opens file-chooser without issue

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Adding gtk3's schema directory (e.g. `/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51`) to `$XDG_DATA_DIRS` works around this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`


### Notify maintainers

@svanderburg @FriedrichAltheide @blitz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466563
