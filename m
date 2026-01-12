From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: famistudio: crash on trying to open a file
Date: Mon, 12 Jan 2026 04:56:13 +0000
Message-ID: <479233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479233
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When you try to open a file in famistudio, it crashes because it can't find GSettings schemas.

### Steps to reproduce

1. Open FamiStudio
2. Click a folder icon on the toolbar

### Expected behaviour

FamiStudio should not crash

### Screenshots

_No response_

### Relevant log output

```console
Default OpenAL audio device is 'OpenAL Soft'
Gtk-Message: 07:47:26.301: Failed to load module "colorreload-gtk-module"

(FamiStudio:56109): GLib-GIO-ERROR **: 07:47:26.354: No GSettings schemas are installed on the system
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #2:1:1]
 1 │ FamiStudio
   · ─────┬────
   ·      ╰── core dumped with SIGABRT (6)
   ╰────
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251224.f9f2c15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/store/7qyp1pr8zr84545kljxrkfv18g5f37ns-source`

### Notify maintainers

@OPNA2608 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479233
