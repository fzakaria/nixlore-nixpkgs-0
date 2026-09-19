From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mint-l-icons: 1.8.2 -> 1.8.3
Date: Sat, 19 Sep 2026 08:16:30 +0000
Message-ID: <564823.patch.7e81733450cc@nixpkgs.nixlore.dev>
In-Reply-To: <564823@nixpkgs.nixlore.dev>
References: <564823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564823/commits/7e81733450ccaeca283ee17198be9a415f625bba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-icons/compare/5f5957bc87af839ffdcaa779d099b217bb6825a2...ddb43425b35aaf15a8d5ba74059b5b72c2a383e2
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 24d70ff2e05e..f743c92c4bb4 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -9,14 +9,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-icons";
     # They don't really do tags, this is just a named commit.
-    rev = "5f5957bc87af839ffdcaa779d099b217bb6825a2";
-    hash = "sha256-9CwO0x9+hcUSZDviysn5EvH48oJuO6QhsfeNqWakm9M=";
+    rev = "ddb43425b35aaf15a8d5ba74059b5b72c2a383e2";
+    hash = "sha256-Vfhlor9RZpDc7zLs90hRreZco3uR/OmoH3QQvMg0kVk=";
   };
 
   propagatedBuildInputs = [
