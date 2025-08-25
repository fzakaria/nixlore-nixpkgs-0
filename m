From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.x690: 1.0.0 -> 1.0.0post1
Date: Mon, 25 Aug 2025 22:42:34 +0000
Message-ID: <436923.patch.47b00449cfd9@nixpkgs.nixlore.dev>
In-Reply-To: <436923@nixpkgs.nixlore.dev>
References: <436923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436923/commits/47b00449cfd98838f0c511cf14af3c2ae073ef18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x690/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/x690/default.nix b/pkgs/development/python-modules/x690/default.nix
index 61ec38319a6b..8edb48cc2f48 100644
--- a/pkgs/development/python-modules/x690/default.nix
+++ b/pkgs/development/python-modules/x690/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "x690";
-  version = "1.0.0";
+  version = "1.0.0post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exhuma";
     repo = "x690";
     tag = "v${version}";
-    hash = "sha256-yU4FABlTAFoj87SJXDA+sVCJT3pCbYxpTXp7Ja2ltGE=";
+    hash = "sha256-HNKZq6VfqYAih2SrhGChC2jaQ76dhzKM/Mcr6pVYFE4=";
   };
 
   build-system = [
