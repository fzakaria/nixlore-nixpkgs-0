From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon-tweaks: 2.3.0 -> 2.4.0
Date: Sun, 27 Jul 2025 02:38:22 +0000
Message-ID: <428748.patch.b556fac3fb81@nixpkgs.nixlore.dev>
In-Reply-To: <428748@nixpkgs.nixlore.dev>
References: <428748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428748/commits/b556fac3fb814c2d305d63a036c0376735ad6b53
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pantheon-tweaks/pantheon-tweaks/compare/2.3.0...2.4.0
---
 pkgs/by-name/pa/pantheon-tweaks/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pantheon-tweaks/package.nix b/pkgs/by-name/pa/pantheon-tweaks/package.nix
index cb14ba5c5451..b18666199594 100644
--- a/pkgs/by-name/pa/pantheon-tweaks/package.nix
+++ b/pkgs/by-name/pa/pantheon-tweaks/package.nix
@@ -11,20 +11,19 @@
   wrapGAppsHook4,
   gnome-settings-daemon,
   gtk4,
-  libgee,
   pango,
   pantheon,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pantheon-tweaks";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "pantheon-tweaks";
     repo = "pantheon-tweaks";
     rev = version;
-    hash = "sha256-+dkjmeY4WJfXwgNR8HlRaVfvS/2icbi8eSAkiB9x7uI=";
+    hash = "sha256-/fHhVErLIQMSRkri6vqc11yZr0YaLeQTUh986If8mVg=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gnome-settings-daemon # org.gnome.settings-daemon.plugins.xsettings
     gtk4
-    libgee
     pango
   ]
   ++ (with pantheon; [
