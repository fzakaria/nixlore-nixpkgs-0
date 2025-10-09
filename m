From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ec2-metadata: 2.16.0 -> 2.17.0
Date: Thu, 09 Oct 2025 18:48:17 +0000
Message-ID: <450391.patch.a2b9934ae80c@nixpkgs.nixlore.dev>
In-Reply-To: <450391@nixpkgs.nixlore.dev>
References: <450391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450391/commits/a2b9934ae80ccb8214338ff0a7e68af1fdb3eae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ec2-metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ec2-metadata/default.nix b/pkgs/development/python-modules/ec2-metadata/default.nix
index 73534d210193..4fef59816230 100644
--- a/pkgs/development/python-modules/ec2-metadata/default.nix
+++ b/pkgs/development/python-modules/ec2-metadata/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "ec2-metadata";
-  version = "2.16.0";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ec2_metadata";
     inherit version;
-    hash = "sha256-1Ca89aIVQ+B57Ov+0qoSNuUIgaGJENcya2J9WGE3mD8=";
+    hash = "sha256-rZilr9j09J9ojkiZ3FBSV9oyNzSHYezusPx/x9AMyQ0=";
   };
 
   build-system = [
