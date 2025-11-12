From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: the app is not starting
Date: Wed, 12 Nov 2025 23:10:15 +0000
Message-ID: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when i installed prismlauncher, it won't start, neither on the stable channel 25.05 or the unstable channel, but when i ran a prismlauncher it worked without any problems, idk what the issue is, i see no errors, nothing

### Steps to reproduce

install prism launcher in home manager or nixos, the stable or unstable, i've tried it all same issue

### Expected behaviour

prismlauncher should at least start

### Screenshots

_No response_

### Relevant log output
```console
i'm sorry if i'm not helpful but i couldn't gather much



QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
     0.000 D | Testing "/home/nyxar/.local/share/PrismLauncher/qtlogging.ini" ...
     0.000 D | Testing "/nix/store/pnxk94myhi662zd8vislljw3xaag9w4g-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini" ...
     0.000 D | Loading logging rules from: "/nix/store/pnxk94myhi662zd8vislljw3xaag9w4g-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini"
     0.000 D | Setting log rules:
     0.000 D |      "*.debug=true"
     0.000 D |      "launcher.auth.credentials.debug=false"
     0.000 D |      "launcher.task=false"
     0.000 D |      "launcher.task.net=true"
     0.000 D |      "launcher.task.net.download.debug=false"
     0.000 D |      "launcher.task.net.metacache=false"
     0.000 D |      "launcher.task.net.metacache.http=true"
     0.000 D |      "launcher.task.net.upload=true"
     0.000 D |      "qt.*.debug=false"
     0.000 D | <> Log initialized.
     0.001 D | <> No migration needed from "PolyMC"
     0.001 D | <> No migration needed from "MultiMC"
     0.001 D | Prism Launcher, © 2022-2025 Prism Launcher Contributors, © 2021-2022 PolyMC Contributors, © 2012-2021 MultiMC Contributors
     0.001 D | Version                    :  "9.4"
     0.001 D | Platform                   :  "nixpkgs"
     0.001 D | Git commit                 :  ""
     0.001 D | Git refspec                :  "refs/heads/stable"
     0.001 D | Compiled for               :  "Linux 6.12.53 x86_64"
     0.001 D | Compiled by                :  "GNU - 14.3.0"
     0.001 D | Build Artifact             :  ""
     0.001 D | Updates Enabled           :  No
     0.001 D | Work dir before adjustment :  "/home/nyxar/.config/home-manager"
     0.001 D | Work dir after adjustment  :  "/home/nyxar/.local/share/PrismLauncher"
     0.001 D | Adjusted by                :  "Persistent data path"
     0.001 D | Binary path                :  "/nix/store/pnxk94myhi662zd8vislljw3xaag9w4g-prismlauncher-unwrapped-9.4/bin"
     0.001 D | Application root path      :  "/nix/store/pnxk94myhi662zd8vislljw3xaag9w4g-prismlauncher-unwrapped-9.4"
     0.001 D | <> Paths set.
     0.021 D | Detected default console font: "DejaVu Sans Mono" , substitutions: ""
     0.042 D | <> Settings loaded.
     0.043 D | Detecting proxy settings...
     0.043 D | Using no proxy is an option!
     0.043 D | <> Network done.
     0.044 D | Your language is "en_US"
     0.044 D | <> Translations loaded.
     0.044 D | Started watching  "/home/nyxar/.local/share/PrismLauncher/icons"
     0.044 D | Adding  "icons/curseforge_the-minecraft-story-mode-ultimate-modpack.png"
     0.049 D | Adding  "icons/herobrine_legacy"
     0.064 D | [kf.imageformats.plugins.hdr]: Unknown HDR format: ""
     0.075 D | [kf.imageformats.plugins.xcf]: XCF: read called on non-XCF file
     0.076 D | [kf.imageformats.plugins.hdr]: Unknown HDR format: ""
     0.076 D | [kf.imageformats.plugins.xcf]: XCF: read called on non-XCF file
     0.077 D | Sorting icon list...
     0.077 D | <> Instance icons initialized.
     0.077 D | [Theme] Determining System Widget Theme...
     0.077 D | [Theme] System theme seems to be: "windows"
     0.077 D | [Theme] <> Initializing Icon Themes
     0.077 D | [Theme] Loaded Built-In Icon Theme "pe_colored"
     0.077 D | [Theme] Loaded Built-In Icon Theme "pe_light"
     0.077 D | [Theme] Loaded Built-In Icon Theme "pe_dark"
     0.077 D | [Theme] Loaded Built-In Icon Theme "pe_blue"
     0.078 D | [Theme] Loaded Built-In Icon Theme "breeze_light"
     0.078 D | [Theme] Loaded Built-In Icon Theme "breeze_dark"
     0.078 D | [Theme] Loaded Built-In Icon Theme "OSX"
     0.078 D | [Theme] Loaded Built-In Icon Theme "iOS"
     0.078 D | [Theme] Loaded Built-In Icon Theme "flat"
     0.078 D | [Theme] Loaded Built-In Icon Theme "flat_white"
     0.078 D | [Theme] Loaded Built-In Icon Theme "multimc"
     0.078 D | [Theme] Icon Theme Folder Path:  "/home/nyxar/.local/share/PrismLauncher/iconthemes"
     0.078 D | [Theme] <> Icon themes initialized.
     0.078 D | [Theme] <> Initializing Widget Themes
     0.078 D | [Theme] Loading Built-in Theme: "system"
     0.078 D | [Theme] Loading Built-in Theme: "dark"
     0.078 D | [Theme] Loading Built-in Theme: "bright"
     0.078 D | [Theme] <> Initializing System Widget Themes
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250923.d1d8831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/6x7c6xk6rk8p71lr50d7mdyvn3riw0hs-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461072
