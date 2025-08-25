From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plecost: 1.1.4 -> latest
Date: Mon, 25 Aug 2025 03:28:28 +0000
Message-ID: <436663.patch.a098c81dd990@nixpkgs.nixlore.dev>
In-Reply-To: <436663@nixpkgs.nixlore.dev>
References: <436663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436663/commits/a098c81dd990117aeb9b77cfd48b7ed3d1ceed9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plecost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plecost/package.nix b/pkgs/by-name/pl/plecost/package.nix
index 02a466722abb..64eca014a768 100644
--- a/pkgs/by-name/pl/plecost/package.nix
+++ b/pkgs/by-name/pl/plecost/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "plecost";
-  version = "1.1.4";
+  version = "latest";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication {
     repo = "plecost";
     # Release is untagged
     rev = "aa40e504bee95cf731f0cc9f228bcf5fdfbe6194";
-    sha256 = "K8ESI2EOqH9zBDfSKgVcTKjCMdRhBiwltIbXDt1vF+M=";
+    sha256 = "sha256-K8ESI2EOqH9zBDfSKgVcTKjCMdRhBiwltIbXDt1vF+M=";
   };
 
   patches = [
