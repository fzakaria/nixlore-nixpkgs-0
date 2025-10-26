From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] various: fix typos in nixos directory (incomplete)
Date: Sun, 26 Oct 2025 16:21:41 +0000
Message-ID: <455924.patch.fd14d0951e5c@nixpkgs.nixlore.dev>
In-Reply-To: <455924@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924/commits/fd14d0951e5c5f9d125b725f52fc254e9d267dcc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                          | 1 +
 nixos/doc/manual/release-notes/rl-2111.section.md     | 2 +-
 nixos/doc/manual/release-notes/rl-2311.section.md     | 6 +++---
 nixos/doc/manual/release-notes/rl-2505.section.md     | 2 +-
 nixos/doc/manual/release-notes/rl-2511.section.md     | 6 +++---
 nixos/maintainers/option-usages.nix                   | 2 +-
 nixos/modules/hardware/all-firmware.nix               | 2 +-
 nixos/modules/hardware/tuxedo-drivers.nix             | 2 +-
 nixos/modules/hardware/video/capture/mwprocapture.nix | 2 +-
 nixos/modules/image/amend-repart-definitions.py       | 4 ++--
 nixos/modules/image/repart.nix                        | 4 ++--
 nixos/modules/installer/sd-card/sd-image.nix          | 4 ++--
 nixos/modules/misc/label.nix                          | 2 +-
 nixos/modules/programs/dconf.nix                      | 2 +-
 nixos/modules/programs/firefox.nix                    | 4 ++--
 nixos/modules/programs/nh.nix                         | 2 +-
 nixos/modules/programs/nncp.nix                       | 2 +-
 17 files changed, 25 insertions(+), 24 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index b552986f526b..e0a9664b789a 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -205,6 +205,7 @@ rec {
           ./manual.md \
           $dst/${common.indexPath}
 
+        # typos: ignore-next-line
         cp ${pkgs.roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dst/Roboto.ttf"
 
         mkdir -p $out/nix-support
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 40a1a37483d7..6b56b0ce6c32 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -196,7 +196,7 @@ In addition to numerous new and upgraded packages, this release has the followin
       # Provide languages as ISO 639-2 codes
       # separated by a plus (+) sign.
       # https://en.wikipedia.org/wiki/List_of_ISO_639-2_codes
-      PAPERLESS_OCR_LANGUAGE = "deu+eng+jpn"; # German & English & Japanse
+      PAPERLESS_OCR_LANGUAGE = "deu+eng+jpn"; # German & English & Japanese
     };
   }
   ```
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 3083141e77f6..22fc8f173733 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -293,7 +293,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 
 - `odoo` defaults to v16 now, updated from v15.
 
-- `varnish` was upgraded from v7.2.x to v7.4.x. Refer to upgrade guides vor
+- `varnish` was upgraded from v7.2.x to v7.4.x. Refer to upgrade guides for
   [v7.3](https://varnish-cache.org/docs/7.3/whats-new/upgrading-7.3.html) and
   [v7.4](https://varnish-cache.org/docs/7.4/whats-new/upgrading-7.4.html). The
   current LTS version is still offered as `varnish60`.
@@ -511,7 +511,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 - Package `cloud-sql-proxy` was renamed to `google-cloud-sql-proxy` as it
   cannot be used with other cloud providers.
 
-- Package `pash` was removed due to being archived upstream. Use `powershell`
+- Package `hash` was removed due to being archived upstream. Use `powershell`
   as an alternative.
 
 - The option `services.plausible.releaseCookiePath` has been removed. Plausible
@@ -692,7 +692,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   NixOS configuration.
 
 - GNOME, Pantheon, Cinnamon modules no longer force Qt applications to use
-  Adwaita style. This implemantion  was buggy and is no longer maintained
+  Adwaita style. This implementation  was buggy and is no longer maintained
   upstream. Specifically, Cinnamon defaults to the gtk2 style instead now,
   following the default in Linux Mint). If you still want Adwaita used, you may
   add the following options to your configuration. Please be aware, that it
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3b8575bff47e..8bea08ecd164 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -283,7 +283,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - The `virtualisation.hypervGuest.videoMode` option has been removed. Standard tooling can now be used to configure display modes for Hyper-V VMs.
 
-- Nextcloud's default FPM pool settings have been increased according to upstream recommentations. It's advised
+- Nextcloud's default FPM pool settings have been increased according to upstream recommendations. It's advised
   to review the new defaults and description of
   [](#opt-services.nextcloud.poolSettings).
 
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 6de36567a228..dcf99a83b7b4 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -367,13 +367,13 @@
   - `boot.isNspawnContainer` being `true` implies [](#opt-boot.isContainer) being `true`.
 
 - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
-  This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
+  This allows for fine-grained control over the GPU's performance and maybe required by overclocking software like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
 
 - `bcachefs` file systems will now use the out-of-tree module for supported kernels. The in-tree module has been removed, and users will need to switch to kernels that support the out-of-tree module.
 
 - `boot.plymouth` now has a [`package`](#opt-boot.plymouth.package) option to specify the package used in the module.
 
-- Drivers and utlities for [Tenstorrent](https://tenstorrent.com) have been added. Available as [hardware.tenstorrent](#opt-hardware.tenstorrent.enable).
+- Drivers and utilities for [Tenstorrent](https://tenstorrent.com) have been added. Available as [hardware.tenstorrent](#opt-hardware.tenstorrent.enable).
 
 - Due to [deprecation of gnome-session X11 support](https://blogs.gnome.org/alatiera/2025/06/08/the-x11-session-removal/), `services.desktopManager.pantheon` now defaults to pantheon-wayland session. The X11 session has been removed, see [this issue](https://github.com/elementary/session-settings/issues/91) for details.
 
@@ -468,7 +468,7 @@
 
 - `services.postsrsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.postsrsd.configurePostfix](#opt-services.postsrsd.configurePostfix) option.
 
-- `services.varnish.http_address` has been superseeded by `services.varnish.listen` which is now
+- `services.varnish.http_address` has been superseded by `services.varnish.listen` which is now
   structured config for all of varnish's `-a` variations.
 
 - `services.xserver.desktopManager.deepin` and associated packages have been removed due to being unmaintained. See issue [#422090](https://github.com/NixOS/nixpkgs/issues/422090) for more details.
diff --git a/nixos/maintainers/option-usages.nix b/nixos/maintainers/option-usages.nix
index f876fd3523e7..4fb4152ed04a 100644
--- a/nixos/maintainers/option-usages.nix
+++ b/nixos/maintainers/option-usages.nix
@@ -109,7 +109,7 @@ let
     in
     keepNames (filterChanges (zipLists (tryCollectOptions old) (tryCollectOptions new)));
 
-  # Create a list of modules where each module contains only one failling
+  # Create a list of modules where each module contains only one failing
   # options.
   introspectionModules =
     let
diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 35e34c305a05..2c70423e01b2 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -41,7 +41,7 @@ in
       example = true;
 
       description = ''
-        Whether to enable all firmware, including [unfree packages that must be explictly allowed](https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unfree).
+        Whether to enable all firmware, including [unfree packages that must be explicitly allowed](https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unfree).
 
         Alternatively, use the {option}`hardware.enableRedistributableFirmware` option.
       '';
diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
index 07b9f2b7e6d5..fb619956ce23 100644
--- a/nixos/modules/hardware/tuxedo-drivers.nix
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -42,7 +42,7 @@ in
       - SysFS control of brightness/color/mode for most TUXEDO keyboards
       - Hardware I/O driver for TUXEDO Control Center
 
-      For more inforation it is best to check at the source code description: <https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers>
+      For more information it is best to check at the source code description: <https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers>
     '';
     settings = {
       charging-profile = lib.mkOption {
diff --git a/nixos/modules/hardware/video/capture/mwprocapture.nix b/nixos/modules/hardware/video/capture/mwprocapture.nix
index 6ec23249f5c9..3cd5a5931070 100644
--- a/nixos/modules/hardware/video/capture/mwprocapture.nix
+++ b/nixos/modules/hardware/video/capture/mwprocapture.nix
@@ -26,7 +26,7 @@ in
       # Set the png picture to be displayed when an unsupported input signal is detected.
       options ProCapture unsupported_file=${kernelPackages.mwprocapture}/res/Unsupported.png
 
-      # Set the png picture to be displayed when an loking input signal is detected.
+      # Set the png picture to be displayed when an looking input signal is detected.
       options ProCapture locking_file=${kernelPackages.mwprocapture}/res/Locking.png
 
       # Message signaled interrupts switch
diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
index 4ca8c3156f8a..939340266ab7 100644
--- a/nixos/modules/image/amend-repart-definitions.py
+++ b/nixos/modules/image/amend-repart-definitions.py
@@ -1,6 +1,6 @@
 #!/usr/bin/env python
 
-"""Amend systemd-repart definiton files.
+"""Amend systemd-repart definition files.
 
 In order to avoid Import-From-Derivation (IFD) when building images with
 systemd-repart, the definition files created by Nix need to be amended with the
@@ -67,7 +67,7 @@ def main() -> None:
     """Amend the provided repart definitions by adding CopyFiles= instructions.
 
     For each file specified in the `contents` field of a partition in the
-    partiton config file, a `CopyFiles=` instruction is added to the
+    partition config file, a `CopyFiles=` instruction is added to the
     corresponding definition file.
 
     The same is done for every store path of the `closure` field.
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 7f53c62fecbe..54f07eb8c48a 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -81,7 +81,7 @@ let
             SizeMaxBytes = "2G";
           };
           description = ''
-            Specify the repart options for a partiton as a structural setting.
+            Specify the repart options for a partition as a structural setting.
             See {manpage}`repart.d(5)`
             for all available options.
           '';
@@ -385,7 +385,7 @@ in
               defined for '${fileName}' is ${toString labelLength} characters long.
               The suggested maximum label length is ${toString suggestedMaxLabelLength}.
 
-              If you use sytemd-sysupdate style A/B updates, this might
+              If you use systemd-sysupdate style A/B updates, this might
               not leave enough space to increment the version number included in
               the label in a future release. For example, if your label is
               ${toString GPTMaxLabelLength} characters long (the maximum enforced by UEFI) and
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index b3251f9c6e1d..faec6ed48d10 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -124,7 +124,7 @@ in
       description = ''
         Label for the NixOS root volume.
         Usually used when creating a recovery NixOS media installation
-        that avoids conflicting with previous instalation label.
+        that avoids conflicting with previous installation label.
       '';
     };
 
@@ -146,7 +146,7 @@ in
       type = types.package;
       default = rootfsImage;
       description = ''
-        The finished root partition image with all custom fileystem modifications.
+        The finished root partition image with all custom filesystem modifications.
         Used to override the filesystem creator itself.
       '';
     };
diff --git a/nixos/modules/misc/label.nix b/nixos/modules/misc/label.nix
index 251b77c20f98..1b2b790c642c 100644
--- a/nixos/modules/misc/label.nix
+++ b/nixos/modules/misc/label.nix
@@ -26,7 +26,7 @@ in
 
         Can be overridden by setting {env}`NIXOS_LABEL`.
 
-        Useful for not loosing track of configurations built from different
+        Useful for not losing track of configurations built from different
         nixos branches/revisions, e.g.:
 
         ```
diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 767a0bf9632f..42ec0571ef59 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -127,7 +127,7 @@ let
             {
               "com/raggesilver/BlackBox" = {
                 scrollback-lines = mkUint32 10000;
-                theme-dark = "Tommorow Night";
+                theme-dark = "Tomorrow Night";
               };
             }
           '';
diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 2012fe157e18..b83284c79477 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -254,7 +254,7 @@ in
       description = ''
         AutoConfig files can be used to set and lock preferences that are not covered
         by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifiying specific
+        change user preferences or prevent the end user from modifying specific
         preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
       '';
     };
@@ -265,7 +265,7 @@ in
       description = ''
         AutoConfig files can be used to set and lock preferences that are not covered
         by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifiying specific
+        change user preferences or prevent the end user from modifying specific
         preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
 
         Files are concated and autoConfig is appended.
diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index d40c445b2f6b..6bcb0d01b9a7 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -26,7 +26,7 @@ in
         The string that will be used for the `NH_FLAKE` environment variable.
 
         `NH_FLAKE` is used by nh as the default flake for performing actions, such as
-        `nh os switch`. This behaviour can be overriden per-command with environment
+        `nh os switch`. This behaviour can be overridden per-command with environment
         variables that will take priority.
 
         - `NH_OS_FLAKE`: will take priority for `nh os` commands.
diff --git a/nixos/modules/programs/nncp.nix b/nixos/modules/programs/nncp.nix
index 1e8a345aaa1e..8ca668b1c8df 100644
--- a/nixos/modules/programs/nncp.nix
+++ b/nixos/modules/programs/nncp.nix
@@ -44,7 +44,7 @@ in
       description = ''
         NNCP configuration, see
         <http://www.nncpgo.org/Configuration.html>.
-        At runtime these settings will be overlayed by the contents of
+        At runtime these settings will be overlaid by the contents of
         [](#opt-programs.nncp.secrets) into the file
         `${nncpCfgFile}`. Node keypairs go in
         `secrets`, do not specify them in
