From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rstcheck: fix hash
Date: Tue, 17 Nov 2026 11:35:46 +0000
Message-ID: <589473.patch.c96c668122d4@nixpkgs.nixlore.dev>
In-Reply-To: <589473@nixpkgs.nixlore.dev>
References: <589473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589473/commits/c96c668122d40d87a4e5028b4e84bc49abe94beb
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rstcheck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index 25dcd72ae5a6..2c293dbc3cd5 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -18,8 +18,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rstcheck";
     repo = "rstcheck";
-    hash = "sha256-DvVTgzoLohVmnaLY9UYVILCXL7O474m5m7djvlYPRqE=";
     tag = "v${finalAttrs.version}";
+    hash = "sha256-GAo0JAlpUqdlyZoUMtloHYcI5kDviTDJtZkAmZqUPBQ=";
   };
 
   build-system = [
