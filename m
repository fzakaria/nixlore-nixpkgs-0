From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: the app is not starting
Date: Thu, 13 Nov 2025 18:14:52 +0000
Message-ID: <461072.c3529093202@nixpkgs.nixlore.dev>
In-Reply-To: <461072@nixpkgs.nixlore.dev>
References: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072#issuecomment-3529093202
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
     0.001 D | Testing "/home/nyxar/.local/share/PrismLauncher/qtlogging.ini" ...
     0.002 D | Testing "/nix/store/dkvkg3ylkl257ia4k0c4qgakkh8gbksv-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini" ...
     0.002 D | Loading logging rules from: "/nix/store/dkvkg3ylkl257ia4k0c4qgakkh8gbksv-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini"
     0.002 D | Setting log rules:
     0.002 D |      "*.debug=true"
     0.002 D |      "launcher.auth.credentials.debug=false"
     0.002 D |      "launcher.task=false"
     0.002 D |      "launcher.task.net=true"
     0.002 D |      "launcher.task.net.download.debug=false"
     0.002 D |      "launcher.task.net.metacache=false"
     0.002 D |      "launcher.task.net.metacache.http=true"
     0.002 D |      "launcher.task.net.upload=true"
     0.002 D |      "qt.*.debug=false"
     0.002 D | <> Log initialized.
     0.002 D | <> No migration needed from "PolyMC"
     0.002 D | <> No migration needed from "MultiMC"
     0.002 D | Prism Launcher, © 2022-2025 Prism Launcher Contributors, © 2021-2022 PolyMC Contributors, © 2012-2021 MultiMC Contributors
     0.002 D | Version                    :  "9.4"
     0.002 D | Platform                   :  "nixpkgs"
     0.002 D | Git commit                 :  ""
     0.002 D | Git refspec                :  "refs/heads/stable"
     0.002 D | Compiled for               :  "Linux 6.12.53 x86_64"
     0.002 D | Compiled by                :  "GNU - 14.3.0"
     0.002 D | Build Artifact             :  ""
     0.002 D | Updates Enabled           :  No
     0.002 D | Work dir before adjustment :  "/home/nyxar/.config/home-manager"
     0.002 D | Work dir after adjustment  :  "/home/nyxar/.local/share/PrismLauncher"
     0.002 D | Adjusted by                :  "Persistent data path"
     0.002 D | Binary path                :  "/nix/store/dkvkg3ylkl257ia4k0c4qgakkh8gbksv-prismlauncher-unwrapped-9.4/bin"
     0.002 D | Application root path      :  "/nix/store/dkvkg3ylkl257ia4k0c4qgakkh8gbksv-prismlauncher-unwrapped-9.4"
     0.002 D | <> Paths set.
     0.056 D | Detected default console font: "DejaVu Sans Mono" , substitutions: ""
     0.086 D | <> Settings loaded.
     0.087 D | Detecting proxy settings...
     0.087 D | Using no proxy is an option!
     0.087 D | <> Network done.
     0.090 D | Your language is "en_US"
     0.090 D | <> Translations loaded.
     0.091 D | Started watching  "/home/nyxar/.local/share/PrismLauncher/icons"
     0.091 D | Adding  "icons/herobrine_legacy"
     0.141 D | [kf.imageformats.plugins.hdr]: Unknown HDR format: ""
     0.172 D | [kf.imageformats.plugins.xcf]: XCF: read called on non-XCF file
     0.174 D | Adding  "icons/curseforge_the-minecraft-story-mode-ultimate-modpack.png"
     0.174 D | Sorting icon list...
     0.175 D | <> Instance icons initialized.
     0.175 D | [Theme] Determining System Widget Theme...
     0.175 D | [Theme] System theme seems to be: "breeze"
     0.175 D | [Theme] <> Initializing Icon Themes
     0.175 D | [Theme] Loaded Built-In Icon Theme "pe_colored"
     0.175 D | [Theme] Loaded Built-In Icon Theme "pe_light"
     0.176 D | [Theme] Loaded Built-In Icon Theme "pe_dark"
     0.176 D | [Theme] Loaded Built-In Icon Theme "pe_blue"
     0.176 D | [Theme] Loaded Built-In Icon Theme "breeze_light"
     0.176 D | [Theme] Loaded Built-In Icon Theme "breeze_dark"
     0.176 D | [Theme] Loaded Built-In Icon Theme "OSX"
     0.176 D | [Theme] Loaded Built-In Icon Theme "iOS"
     0.176 D | [Theme] Loaded Built-In Icon Theme "flat"
     0.176 D | [Theme] Loaded Built-In Icon Theme "flat_white"
     0.176 D | [Theme] Loaded Built-In Icon Theme "multimc"
     0.176 D | [Theme] Icon Theme Folder Path:  "/home/nyxar/.local/share/PrismLauncher/iconthemes"
     0.176 D | [Theme] <> Icon themes initialized.
     0.176 D | [Theme] <> Initializing Widget Themes
     0.177 D | [Theme] Loading Built-in Theme: "system"
     0.177 D | [Theme] Loading Built-in Theme: "dark"
     0.177 D | [Theme] Loading Built-in Theme: "bright"
     0.177 D | [Theme] <> Initializing System Widget Themes
     0.184 D | [Theme] Loading System Theme: "Breeze"
     0.184 D | [Theme] Loading System Theme: "Windows"
     0.184 D | [Theme] Loading System Theme: "Fusion"
     0.184 D | [Theme] Theme Folder Path:  "/home/nyxar/.local/share/PrismLauncher/themes"
     0.184 D | [Theme] <> Widget themes initialized.
     0.184 D | [Theme] CatPacks Folder Path: "/home/nyxar/.local/share/PrismLauncher/catpacks"
     0.190 D | Instance path              :  "instances"
     0.190 D | Loading Instances...
     0.190 D | Discovering instances in "/home/nyxar/.local/share/PrismLauncher/instances"
     0.190 D | Found instance ID "1.20.6"
     0.190 D | Found instance ID "1.19"
     0.190 D | Found instance ID "1.21.1"
     0.190 D | Will load group list now.
     0.191 D | Group list loaded.
     0.191 D | Loaded instance  "1.20.6"  from  "/home/nyxar/.local/share/PrismLauncher/instances/1.20.6"
     0.192 D | Loaded instance  "1.19"  from  "/home/nyxar/.local/share/PrismLauncher/instances/1.19"
     0.193 D | Loaded instance  "1.21.1"  from  "/home/nyxar/.local/share/PrismLauncher/instances/1.21.1"
     0.193 D | <> Instances loaded.
     0.193 D | Loading accounts...
     0.194 D | AccountList: Queued default account with internal ID  "d8f0686869404cf9967474936b4fa229"  to refresh first
     2.730 D | AuthFlow: "Logging in with Microsoft account."
     2.821 D | RefreshSchedule: Processing account  "Nyxar5842"  with internal ID  "d8f0686869404cf9967474936b4fa229"
     2.821 D | <> Accounts loaded.
     2.869 D | <> Cache initialized.
     2.869 D | Downloading Translations Index...
GameMode ERROR: D-Bus error: Could not call method 'QueryStatus' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
     2.904 D | Detected native libraries: "/nix/store/0ry50wpmnzsma0zdmzl2ia1gxcg6nc4m-glfw-minecraft-3.4/lib/libglfw.so" "/nix/store/p2j49vin6l2xfh1sm0rkn2c9q6nkvqb6-openal-soft-1.24.2/lib/libopenal.so"
     2.904 D | [Theme] <> Icon theme set.
     2.904 D | [Theme] applying theme "System"
     2.912 D | [Theme] <> Application theme set.
     2.928 F | Cannot mix incompatible Qt library (6.9.2) with this library (6.9.3)
```
as you can see in the last line you cann there's issue with the version that's being used, the qtbase and qtsvg
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/pr/prismlauncher/package.nix#L65
