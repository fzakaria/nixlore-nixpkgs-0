From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragha: remove unused pcre dependency
Date: Sun, 03 Aug 2025 13:26:56 +0000
Message-ID: <430638.patch.7a010f1bfd65@nixpkgs.nixlore.dev>
In-Reply-To: <430638@nixpkgs.nixlore.dev>
References: <430638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430638/commits/7a010f1bfd65de57145c4f16fee44d3acd1484ed
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pragha/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
index e3ef9f3cdfc6..a96b037d8c5b 100644
--- a/pkgs/applications/audio/pragha/default.nix
+++ b/pkgs/applications/audio/pragha/default.nix
@@ -8,7 +8,6 @@
   dbus-glib,
   desktop-file-utils,
   hicolor-icon-theme,
-  pcre,
   qtbase,
   sqlite,
   taglib,
@@ -74,7 +73,6 @@ mkDerivation rec {
       gtk3
       hicolor-icon-theme
       libpeas
-      pcre
       qtbase
       sqlite
       taglib
