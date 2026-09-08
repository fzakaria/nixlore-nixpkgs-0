From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] power-profiles-daemon: drop unused systemd dependency
Date: Tue, 08 Sep 2026 20:50:21 +0000
Message-ID: <561414.patch.44711936263e@nixpkgs.nixlore.dev>
In-Reply-To: <561414@nixpkgs.nixlore.dev>
References: <561414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561414/commits/44711936263e126f0e02623e0931d5c86983a111
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/power-profiles-daemon/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/power-profiles-daemon/package.nix b/pkgs/by-name/po/power-profiles-daemon/package.nix
index fabb6ed3f710..199d98831b0a 100644
--- a/pkgs/by-name/po/power-profiles-daemon/package.nix
+++ b/pkgs/by-name/po/power-profiles-daemon/package.nix
@@ -21,7 +21,6 @@
   libxslt,
   upower,
   umockdev,
-  systemd,
   python3,
   nixosTests,
   nix-update-script,
@@ -74,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bash-completion
     libgudev
-    systemd
     upower
     glib
     polkit
