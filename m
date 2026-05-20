From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] accountsservice: replace systemd dependency with systemdLibs
Date: Wed, 20 May 2026 01:29:04 +0000
Message-ID: <522115.patch.6a4e169e1e88@nixpkgs.nixlore.dev>
In-Reply-To: <522115@nixpkgs.nixlore.dev>
References: <522115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522115/commits/6a4e169e1e880d3726962b825f42346a08176f55
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accountsservice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 36f274498fea..285a393feb7c 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -8,7 +8,7 @@
   shadow,
   gobject-introspection,
   polkit,
-  systemd,
+  systemdLibs,
   coreutils,
   meson,
   mesonEmulatorHook,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     glib
     polkit
-    systemd
+    systemdLibs
     libxcrypt
   ];
 
