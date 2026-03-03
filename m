From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins: 2.5.0 -> 2.7.0.dev0
Date: Tue, 03 Mar 2026 16:49:59 +0000
Message-ID: <496270.patch.9a4cd593f7a8@nixpkgs.nixlore.dev>
In-Reply-To: <496270@nixpkgs.nixlore.dev>
References: <496270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496270/commits/9a4cd593f7a8680b12ffebac22e46290cb886df1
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
