From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morphe-desktop: 2.5.0 -> 2.6.3
Date: Sun, 06 Dec 2026 19:44:11 +0000
Message-ID: <598427.patch.a64dde4160ec@nixpkgs.nixlore.dev>
In-Reply-To: <598427@nixpkgs.nixlore.dev>
References: <598427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598427/commits/a64dde4160ecefe215005965bc84bab8fbd7cbc9
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morphe-desktop/deps.json   | 2 +-
 pkgs/by-name/mo/morphe-desktop/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/morphe-desktop/deps.json b/pkgs/by-name/mo/morphe-desktop/deps.json
index 4618110ffe52..e100ee2ccd47 100644
--- a/pkgs/by-name/mo/morphe-desktop/deps.json
+++ b/pkgs/by-name/mo/morphe-desktop/deps.json
@@ -1,5 +1,5 @@
 {
-  "app_version": "2.5.0",
+  "app_version": "2.6.3",
   "x86_64-linux": {
     "skiko-awt": {
       "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix
index 479db4d6934a..4f4d19038f46 100644
--- a/pkgs/by-name/mo/morphe-desktop/package.nix
+++ b/pkgs/by-name/mo/morphe-desktop/package.nix
@@ -19,11 +19,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "morphe-desktop";
-  version = "2.5.0";
+  version = "2.6.3";
 
   src = fetchurl {
     url = "https://github.com/MorpheApp/morphe-desktop/releases/download/v${finalAttrs.version}/morphe-desktop-${finalAttrs.version}-all.jar";
-    hash = "sha256-1ku5ahoegxIleDeH4f7fXfbjphqQIshtGlQkMslwRr4=";
+    hash = "sha256-IfjHo/kqgJ0dDxkn5s0TLrPAtcwEQ0H1WjiSrpAlRig=";
   };
 
   __structuredAttrs = true;
