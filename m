From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] cosmic-settings: 1.2.0 -> 1.4.0
Date: Thu, 23 Jul 2026 02:47:48 +0000
Message-ID: <544750.patch.d6f27e05007b@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750/commits/d6f27e05007bb0b7625fed6e83a49d0f126a5608
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-settings/dedup-libcosmic.patch  | 112 ------------------
 pkgs/by-name/co/cosmic-settings/package.nix   |  14 +--
 2 files changed, 5 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-settings/dedup-libcosmic.patch

diff --git a/pkgs/by-name/co/cosmic-settings/dedup-libcosmic.patch b/pkgs/by-name/co/cosmic-settings/dedup-libcosmic.patch
deleted file mode 100644
index 00d00905de3b..000000000000
--- a/pkgs/by-name/co/cosmic-settings/dedup-libcosmic.patch
+++ /dev/null
@@ -1,112 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 46d491a..ea60cd9 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1774,7 +1774,7 @@ dependencies = [
- [[package]]
- name = "cosmic-theme"
- version = "1.0.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "almost",
-  "configparser",
-@@ -3158,7 +3158,7 @@ dependencies = [
- [[package]]
- name = "iced"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "dnd",
-  "iced_accessibility",
-@@ -3214,7 +3214,7 @@ dependencies = [
- [[package]]
- name = "iced_debug"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "iced_core",
-  "iced_futures",
-@@ -3238,7 +3238,7 @@ dependencies = [
- [[package]]
- name = "iced_graphics"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "bitflags 2.12.1",
-  "bytemuck",
-@@ -3259,7 +3259,7 @@ dependencies = [
- [[package]]
- name = "iced_program"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "iced_graphics",
-  "iced_runtime",
-@@ -3268,7 +3268,7 @@ dependencies = [
- [[package]]
- name = "iced_renderer"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "iced_graphics",
-  "iced_tiny_skia",
-@@ -3280,7 +3280,7 @@ dependencies = [
- [[package]]
- name = "iced_runtime"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "bytes",
-  "cosmic-client-toolkit",
-@@ -3296,7 +3296,7 @@ dependencies = [
- [[package]]
- name = "iced_tiny_skia"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "bytemuck",
-  "cosmic-text",
-@@ -3313,7 +3313,7 @@ dependencies = [
- [[package]]
- name = "iced_wgpu"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "as-raw-xcb-connection",
-  "bitflags 2.12.1",
-@@ -3344,7 +3344,7 @@ dependencies = [
- [[package]]
- name = "iced_widget"
- version = "0.14.2"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "cosmic-client-toolkit",
-  "dnd",
-@@ -3364,7 +3364,7 @@ dependencies = [
- [[package]]
- name = "iced_winit"
- version = "0.14.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "cosmic-client-toolkit",
-  "cursor-icon",
-@@ -4455,7 +4455,7 @@ checksum = "68ab91017fe16c622486840e4c83c9a37afeff978bd239b5293d61ece587de66"
- [[package]]
- name = "libcosmic"
- version = "1.0.0"
--source = "git+https://github.com/pop-os/libcosmic#f0f68933f1552857e2165fc0fa953228107bddef"
-+source = "git+https://github.com/pop-os/libcosmic#a991d7bb433f67016c1473e8e4a03691ededd75a"
- dependencies = [
-  "apply",
-  "ashpd 0.12.3",
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index bfdc70e203c6..608a508f466a 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -15,6 +15,7 @@
   pipewire,
   pulseaudio,
   udev,
+  dav1d,
   cosmic-randr,
   xkeyboard_config,
   nix-update-script,
@@ -27,23 +28,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings";
-  version = "1.2.0";
+  version = "1.4.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-settings";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-zs8QJc8bLbLLj1lqLsxdgkVOLIHqk+fOEyNEEmViv0g=";
+    hash = "sha256-+MpSThb9+9S/M//eNKL6Yr+pphrHN/3vMDKT8lo7lT8=";
   };
 
-  cargoPatches = [
-    # A different reference to the `libcosmic` crate was added
-    # Remove this patch once upstream fixes their lockfile.
-    ./dedup-libcosmic.patch
-  ];
-
-  cargoHash = "sha256-rYjizOCcLJ4aq3UB5xEwWq5+KvrSi5PCUTIwUM/wegM=";
+  cargoHash = "sha256-+2Z0KbZKWbWtKA1jWY6/431i9/ax0ncivD2qzlNNIiE=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -64,6 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pipewire
     pulseaudio
     udev
+    dav1d
   ];
 
   dontUseJustBuild = true;
