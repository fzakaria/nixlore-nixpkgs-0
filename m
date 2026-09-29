From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zammad: 7.2.0 -> 7.2.2
Date: Tue, 29 Sep 2026 13:43:26 +0000
Message-ID: <568263.patch.0b911d26442f@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263/commits/0b911d26442fcc822c0a7c75ad3c3ee707a4f2fc
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zammad/zammad/compare/7.2.0...7.2.2

Changelog: https://zammad.com/en/product/releases/7-2-2
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 +-
 pkgs/by-name/za/zammad/gemset.nix                 | 8 ++++----
 pkgs/by-name/za/zammad/package.nix                | 2 +-
 pkgs/by-name/za/zammad/source.json                | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 902b2367f016..2689ae375901 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -229,7 +229,7 @@
 
 - The postsrsd module now supports integrating with Postfix as a milter. The [](#opt-services.postsrsd.configurePostfix) option has become an enum to reflect the different integration options. Boolean values are deprecated and will be removed in NixOS 27.05. The previous default `true` is equivalent to `socketmap`.
 
-- `zammad` has been updated to v7.2.0 to fix recent security issues. Because this version drops support for `elasticsearch` v7 and since v8 is not available in nixpkgs so far, running Zammad with Elasticsearch currently is not supported. See [#568263](https://github.com/NixOS/nixpkgs/pull/568263) for details.
+- `zammad` has been updated to v7.2.2 to fix recent security issues. Because this version drops support for `elasticsearch` v7 and since v8 is not available in nixpkgs so far, running Zammad with Elasticsearch currently is not supported. See [#568263](https://github.com/NixOS/nixpkgs/pull/568263) for details.
 
 - The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting `services.mullvad-vpn.package` to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable `services.mullvad-vpn.gui.enable`. The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
 
diff --git a/pkgs/by-name/za/zammad/gemset.nix b/pkgs/by-name/za/zammad/gemset.nix
index fb6b83b7d614..25c0f9d8ea31 100644
--- a/pkgs/by-name/za/zammad/gemset.nix
+++ b/pkgs/by-name/za/zammad/gemset.nix
@@ -943,10 +943,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18q33rfwsiggaq8h9bzvqhl70y1nlrfbcb2xwap2jwvpd20gv1x3";
+      sha256 = "106r2277f3s9x10rzdjcarhsxfzjnn4my92aygv8hdrm1c0dwwjp";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "5.1.4";
   };
   dartsass-rails = {
     dependencies = [
@@ -3119,10 +3119,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mz3sswgbq0wfy0r044zg6qq72kzxar96kf0c2nbc5rmvh8jcx6d";
+      sha256 = "1biqhfhcan9mv06312r27ibw9r25530a7if7aa70wmalfbkq4r0k";
       type = "gem";
     };
-    version = "1.0.1";
+    version = "1.0.3";
   };
   rack-session = {
     dependencies = [
diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 1b78c6c3fbbd..afe919ab1a8c 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -23,7 +23,7 @@
 
 let
   pname = "zammad";
-  version = "7.2.0";
+  version = "7.2.2";
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
diff --git a/pkgs/by-name/za/zammad/source.json b/pkgs/by-name/za/zammad/source.json
index be7cee4ce60b..75107df40d94 100644
--- a/pkgs/by-name/za/zammad/source.json
+++ b/pkgs/by-name/za/zammad/source.json
@@ -1,8 +1,8 @@
 {
   "owner": "zammad",
   "repo": "zammad",
-  "rev": "9a69c6b85b1b4f7d3ed62991d3c90552d97d7b32",
-  "hash": "sha256-kH3/Kh5fLLwx/kM4VjX79fjDS1pJtOcbe0bGNOFCTek=",
+  "rev": "295796a2df0b38a579846c017383835657687a22",
+  "hash": "sha256-PDrBkRi/hT7IM3Ed1WZ5seoE6EKQVIJp65wLz3bWQew=",
   "fetchSubmodules": true
 }
 
