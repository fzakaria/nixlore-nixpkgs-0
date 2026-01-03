From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dsda-launcher: Wad selector fails to open with rg.gtk.Settings.FileChooser' is not installed
Date: Sat, 03 Jan 2026 21:58:01 +0000
Message-ID: <476717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476717
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In dsda-launcher you can select which wads you want to load under the wad tab.  Clicking this crashes the program.

Looking at STDOUT you can see the following errror
```

[nix-shell:~/nixfiles]$ dsda-launcher
qt.core.qmetaobject.connectslotsbyname: QMetaObject::connectSlotsByName: No matching signal for on_launchGame_pushButton_clicked(bool,QString)

(dsda-launcher:39783): GLib-GIO-ERROR **: 14:52:28.642: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap      (core dumped) dsda-launcher
```

### Steps to reproduce

1. open dsda-launcher
2. Click the WAD type
3. Click the `+`+ button

### Expected behaviour

File chooser launches and I can select a wad

### Screenshots

_No response_

### Relevant log output

```console
[nix-shell:~/nixfiles]$ dsda-launcher
qt.core.qmetaobject.connectslotsbyname: QMetaObject::connectSlotsByName: No matching signal for on_launchGame_pushButton_clicked(bool,QString)

(dsda-launcher:39783): GLib-GIO-ERROR **: 14:52:28.642: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap      (core dumped) dsda-launcher
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251231.f665af0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/kjm36fsvbrcw8zm2k1dbhahc4pzvsvsq-source`



### Notify maintainers

@Gliczy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476717
