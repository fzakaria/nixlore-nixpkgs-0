From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-x-icons: 1.8.1 -> 1.8.2
Date: Mon, 07 Dec 2026 02:05:46 +0000
Message-ID: <598555.patch.857b0d904b64@nixpkgs.nixlore.dev>
In-Reply-To: <598555@nixpkgs.nixlore.dev>
References: <598555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598555/commits/857b0d904b645755db54a805846d6bf718346c97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-x-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-x-icons/package.nix b/pkgs/by-name/mi/mint-x-icons/package.nix
index c19b41031bac..0b0ede1306f0 100644
--- a/pkgs/by-name/mi/mint-x-icons/package.nix
+++ b/pkgs/by-name/mi/mint-x-icons/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-x-icons";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-x-icons";
     rev = version;
-    hash = "sha256-hEj0Zipy7OmhEXNOhFsCIGy6hL7IQYlytxbdpQnsD7Q=";
+    hash = "sha256-e5OJ4QusqNjArMAVvnqAICi7a7A1j3PotiraJMOIJIs=";
   };
 
   propagatedBuildInputs = [
