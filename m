From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.wrapQtAppsHook: libqwayland.so uses incompatible Qt library. (6.10.0) [release]
Date: Tue, 03 Mar 2026 10:36:42 +0000
Message-ID: <496168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496168
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm using qt6.wrapQtAppsHook in https://github.com/marijanp/certilia-overlay/blob/main/package.nix
On wayland the application simply crashes and I have to force xwayland for it to work.

When I run the application with `QT_DEBUG_PLUGINS=1` I see the following output:
```
qt.core.plugin.factoryloader: "The plugin '/nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqwayland.so' uses incompatible Qt library. (6.10.0) [release]" 
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
```

### Steps to reproduce

QT_DEBUG_PLUGINS=1 nix run github:marijanp/certilia-overlay

### Expected behaviour

application does not crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260227.dd9b079`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/kzqqrhnhh9q3dnrj3x10cdihmj09yc8p-source`

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496168
