From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.x690: 1.0.0post1 -> 1.0.0
Date: Tue, 05 May 2026 03:07:10 +0000
Message-ID: <516718.patch.dbabfd22566d@nixpkgs.nixlore.dev>
In-Reply-To: <516718@nixpkgs.nixlore.dev>
References: <516718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516718/commits/dbabfd22566d07bfc8f351f5f8360ebfb64c3328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x690/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/x690/default.nix b/pkgs/development/python-modules/x690/default.nix
index 8edb48cc2f48..61ec38319a6b 100644
--- a/pkgs/development/python-modules/x690/default.nix
+++ b/pkgs/development/python-modules/x690/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "x690";
-  version = "1.0.0post1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exhuma";
     repo = "x690";
     tag = "v${version}";
-    hash = "sha256-HNKZq6VfqYAih2SrhGChC2jaQ76dhzKM/Mcr6pVYFE4=";
+    hash = "sha256-yU4FABlTAFoj87SJXDA+sVCJT3pCbYxpTXp7Ja2ltGE=";
   };
 
   build-system = [
