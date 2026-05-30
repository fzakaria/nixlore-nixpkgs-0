From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxqt.lxqt-panel: migrate to pcre2
Date: Sat, 30 May 2026 11:07:30 +0000
Message-ID: <525921.patch.97bbf0faa590@nixpkgs.nixlore.dev>
In-Reply-To: <525921@nixpkgs.nixlore.dev>
References: <525921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525921/commits/97bbf0faa59063afd7362bb42ebe743fbf6a6d31
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/lxqt-panel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index 9cbfd76e52ae..471fcaf84d97 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -23,7 +23,7 @@
   lxqt-build-tools,
   lxqt-globalkeys,
   lxqt-menu-data,
-  pcre,
+  pcre2,
   qtbase,
   qtsvg,
   qttools,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     lm_sensors
     lxqt-globalkeys
     lxqt-menu-data
-    pcre
+    pcre2
     qtbase
     qtsvg
     qtwayland
