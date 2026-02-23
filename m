From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins: 2.5.0 -> 2.7.0.dev0
Date: Mon, 23 Feb 2026 07:51:38 +0000
Message-ID: <493236.patch.63b56519fcc7@nixpkgs.nixlore.dev>
In-Reply-To: <493236@nixpkgs.nixlore.dev>
References: <493236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493236/commits/63b56519fcc77258501bb8019975053e01c3a3dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buildstream-plugins/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index 201db0932bab..dd8039de9a2d 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "buildstream-plugins";
-  version = "2.5.0";
+  version = "2.7.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "buildstream-plugins";
     tag = version;
-    hash = "sha256-nWs18iYXRcEIWVvIC3pnbhczK7Fxf2Jqk4GT7Dv0EXs=";
+    hash = "sha256-HBC52dwh/JCP/Q3G4iHdMPPlJJTXdIbBupA+q9JWFNM=";
   };
 
   build-system = [
