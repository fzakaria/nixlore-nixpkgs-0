From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-x-icons: 1.8.0 -> 1.8.1
Date: Thu, 29 Oct 2026 01:12:03 +0000
Message-ID: <580333.patch.89b2a3d9378b@nixpkgs.nixlore.dev>
In-Reply-To: <580333@nixpkgs.nixlore.dev>
References: <580333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580333/commits/89b2a3d9378ba954c81914767f5ccfdfbbe9b016
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-x-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-x-icons/package.nix b/pkgs/by-name/mi/mint-x-icons/package.nix
index 26937f12ac0b..c19b41031bac 100644
--- a/pkgs/by-name/mi/mint-x-icons/package.nix
+++ b/pkgs/by-name/mi/mint-x-icons/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-x-icons";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-x-icons";
     rev = version;
-    hash = "sha256-Euc/SEjKWh24vUFH3kXEXlF621n3G8YsE84hk2myOdo=";
+    hash = "sha256-hEj0Zipy7OmhEXNOhFsCIGy6hL7IQYlytxbdpQnsD7Q=";
   };
 
   propagatedBuildInputs = [
