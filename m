From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywalfox-native: 2.7.4 -> 2.9.0
Date: Tue, 05 May 2026 13:01:50 +0000
Message-ID: <516855.patch.50444d7f82b1@nixpkgs.nixlore.dev>
In-Reply-To: <516855@nixpkgs.nixlore.dev>
References: <516855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516855/commits/50444d7f82b1578330938a76514f7d7ed4cbe8cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywalfox-native/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
index 5d95fc013fef..254aae3766ce 100644
--- a/pkgs/by-name/py/pywalfox-native/package.nix
+++ b/pkgs/by-name/py/pywalfox-native/package.nix
@@ -5,7 +5,7 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "pywalfox-native";
-  version = "2.7.4";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
