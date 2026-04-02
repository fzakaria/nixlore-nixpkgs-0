From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.11.2 -> 3.11.4
Date: Thu, 02 Apr 2026 04:12:05 +0000
Message-ID: <505487.c4174510668@nixpkgs.nixlore.dev>
In-Reply-To: <505487@nixpkgs.nixlore.dev>
References: <505487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505487#issuecomment-4174510668
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505487`
Commit: `5dac2a245511d0c44c3974026d521f826afbc386`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 6 packages failed to build:

- flutterPackages-source.v3_35
- gitbutler
- quarto
- quartoMinimal
- rstudio-server
- rstudioServerWrapper

  :white_check_mark: 37 packages built:

- adw-gtk3
- ags
- bitwarden-desktop
- cosmic-settings-daemon
- dart (dart-source)
- dart-sass
- discourse
- discourseAllPlugins
- domine
- feishin
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_38
- fvm
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- mealie
- melos
- pana
- peertube
- protoc-gen-dart
- r2modman
- redisinsight
- rustdesk-flutter
- serverpod_cli
- shopware-cli
- tuliprox
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- voicevox
- vscode-runner

---

Error logs: `aarch64-linux`

gitbutler
<pre>   Compiling gobject-sys v0.18.0
   Compiling gio-sys v0.18.1
   Compiling gdk-sys v0.18.2
   Compiling atk-sys v0.18.2
   Compiling pango-sys v0.18.0
   Compiling gdk-pixbuf-sys v0.18.0
   Compiling cairo-sys-rs v0.18.2
   Compiling glib-macros v0.18.5
   Compiling gtk-sys v0.18.2
   Compiling soup3-sys v0.5.0
   Compiling javascriptcore-rs-sys v1.1.1
   Compiling webkit2gtk-sys v2.0.2
   Compiling gdkx11-sys v0.18.2
   Compiling publicsuffix v2.3.0
error: failed to run custom build command for `pango-sys v0.18.0`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/pango-sys-f7fbb5905fe39e31/build-script-build` (signal: 4, SIGILL: illegal instruction)
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
