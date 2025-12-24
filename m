From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mint-l-icons: 1.7.9 -> 1.8.0
Date: Wed, 24 Dec 2025 15:31:57 +0000
Message-ID: <473877.patch.aba238f0b8f3@nixpkgs.nixlore.dev>
In-Reply-To: <473877@nixpkgs.nixlore.dev>
References: <473877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473877/commits/aba238f0b8f3912c9eaa9f2fb874f30ce2e25577
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-icons/compare/fa88b00e10b0978e0309acccfa95d80005422b1a...256fe2e44655ce197701e35aefc40f49fe30356d
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index a77866067328..74d1100c6d07 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
-  version = "1.7.9";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-icons";
     # They don't really do tags, this is just a named commit.
-    rev = "fa88b00e10b0978e0309acccfa95d80005422b1a";
-    hash = "sha256-XXy1eO0a/5bBnP/inaUa/c09D/6QDmnik1LH382NGIw=";
+    rev = "256fe2e44655ce197701e35aefc40f49fe30356d";
+    hash = "sha256-BYzgGOVmUZBkz6lG1vFXtqiyUf3xnhXsoP+q4aLLMJs=";
   };
 
   propagatedBuildInputs = [
