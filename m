From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mint-y-icons: 1.9.5 -> 1.9.6
Date: Wed, 07 Oct 2026 10:13:23 +0000
Message-ID: <571259.patch.e7b008d1c88f@nixpkgs.nixlore.dev>
In-Reply-To: <571259@nixpkgs.nixlore.dev>
References: <571259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571259/commits/e7b008d1c88fc4176cebada80c8f0df1dc080df3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-y-icons/compare/1.9.5...1.9.6
---
 pkgs/by-name/mi/mint-y-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-y-icons/package.nix b/pkgs/by-name/mi/mint-y-icons/package.nix
index 57fe30e4c654..1e5e86c75604 100644
--- a/pkgs/by-name/mi/mint-y-icons/package.nix
+++ b/pkgs/by-name/mi/mint-y-icons/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-y-icons";
-  version = "1.9.5";
+  version = "1.9.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-y-icons";
     rev = version;
-    hash = "sha256-Y8ubHmyXAFkPyKf7P1qHzMpZD8PiiHo3eNgaccSuiaY=";
+    hash = "sha256-R/q89ShfQkt2YoI08Yvbr6Fy69MxENSjJoiFuLuSPE8=";
   };
 
   propagatedBuildInputs = [
