From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.purepng: 0.2.0 -> 0.1.3
Date: Sun, 24 Aug 2025 13:22:26 +0000
Message-ID: <436470.patch.15edb2a0acda@nixpkgs.nixlore.dev>
In-Reply-To: <436470@nixpkgs.nixlore.dev>
References: <436470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436470/commits/15edb2a0acdaa6eefdc876fe7ac6e2473e107b55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/purepng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
index 056532f8e1cc..bd5dd9e12ffb 100644
--- a/pkgs/development/python-modules/purepng/default.nix
+++ b/pkgs/development/python-modules/purepng/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "purepng";
-  version = "0.2.0";
+  version = "0.1.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
