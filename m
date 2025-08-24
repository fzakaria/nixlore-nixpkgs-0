From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins: 2.4.0 -> 2.5.0
Date: Sun, 24 Aug 2025 14:38:08 +0000
Message-ID: <436489.patch.6de4c5d0e42b@nixpkgs.nixlore.dev>
In-Reply-To: <436489@nixpkgs.nixlore.dev>
References: <436489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436489/commits/6de4c5d0e42bb9be47e57aabb43f0717ed99c220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buildstream-plugins/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index a96957161333..201db0932bab 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "buildstream-plugins";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "buildstream-plugins";
     tag = version;
-    hash = "sha256-VAHDMy4DvNneWP1jhrIZzogZ5Gz5PS/GcFpOg2cGYvs=";
+    hash = "sha256-nWs18iYXRcEIWVvIC3pnbhczK7Fxf2Jqk4GT7Dv0EXs=";
   };
 
   build-system = [
