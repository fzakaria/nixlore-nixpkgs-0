From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karp: fails to launch (EGL not available)
Date: Mon, 31 Aug 2026 08:06:53 +0000
Message-ID: <558288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558288
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

fails to start

### Steps to reproduce

```sh
$ nix profile add nixpkgs#karp
$ karp
qt.qpa.wayland: EGL not available
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
kf.kirigami.layouts: Could not create delegate for ToolBarLayout
kf.kirigami.layouts: qrc:/qt/qml/org/kde/kirigami/controls/ActionToolBar.qml: Object or context destroyed during incubation
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create RHI (backend 2)
Failed to initialize graphics backend for OpenGL.
[1]    32381 IOT instruction (core dumped)  karp


### Expected behaviour

start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```sh
$ nix-shell -p nix-info --run "nix-info -m"                                                                           134 ↵
this path will be fetched (1.7 KiB download, 4.2 KiB unpacked):
  /nix/store/jfbvwc251h73r1jdkmp2a1xylj6901x9-nix-info
copying path '/nix/store/jfbvwc251h73r1jdkmp2a1xylj6901x9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-27-generic, Ubuntu, 26.04 LTS (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7ayni2zj0xi0fdwzmdy5alqbq6cl7ivi-nixpkgs/nixpkgs`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/558288
