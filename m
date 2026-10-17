From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flare-capa: 9.4.0 -> 10.0.0
Date: Sat, 17 Oct 2026 02:01:23 +0000
Message-ID: <575083.patch.cf4779996127@nixpkgs.nixlore.dev>
In-Reply-To: <575083@nixpkgs.nixlore.dev>
References: <575083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575083/commits/cf477999612751d45f979fe62dd458f57e9499da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flare-capa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flare-capa/default.nix b/pkgs/development/python-modules/flare-capa/default.nix
index 450c6624282d..0280b64be003 100644
--- a/pkgs/development/python-modules/flare-capa/default.nix
+++ b/pkgs/development/python-modules/flare-capa/default.nix
@@ -47,7 +47,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flare-capa";
-  version = "9.4.0";
+  version = "10.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mandiant";
     repo = "capa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9ML+TJe9NprBEy4W7XKahmUTM0d4vY0zIFs6MxYzZ8=";
+    hash = "sha256-Gs3Dq8JvZ1frsAtvMwbasRZ5RawTyEG0JicFfVYtH9k=";
     fetchSubmodules = true;
   };
 
