From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] sweethome3d: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:15 +0000
Message-ID: <511832.patch.cd17850398d1@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/cd17850398d11e74617f59e5041a714d4d747086
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sweethome3d/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index c76a9d54ca18..5c7a4e2c84fa 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -9,7 +9,7 @@
   stripJavaArchivesHook,
   gtk3,
   gsettings-desktop-schemas,
-  p7zip,
+  _7zz,
   autoPatchelfHook,
   libxxf86vm,
   libGL,
@@ -93,7 +93,7 @@ stdenv.mkDerivation {
   buildInputs = [
     ant
     jdk
-    p7zip
+    _7zz
     gtk3
     gsettings-desktop-schemas
     libxxf86vm
