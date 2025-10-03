From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] upsies: 2025.09.20 -> 2025.10.09
Date: Fri, 03 Oct 2025 07:58:02 +0000
Message-ID: <448168.patch.7565c6460df2@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/7565c6460df234ed340ab83b0e22dede46f847e3
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index e77e7798a8ac..70a99363ef04 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -17,7 +17,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "upsies";
-  version = "2025.09.20";
+  version = "2025.10.09";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     owner = "plotski";
     repo = "upsies";
     tag = "v${version}";
-    hash = "sha256-g6LS/kJ13IfmDxPJ6hnX4rSxr6TroPM+sIwQeqdHNVs=";
+    hash = "sha256-mFGeN1ic0jTuamKG1QK30rz5OklwEN5Gykk93IOvUco=";
   };
 
   patches = [
