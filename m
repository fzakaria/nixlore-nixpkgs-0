From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simplebayes: 1.5.8 -> 3.2.0
Date: Tue, 26 Aug 2025 15:16:20 +0000
Message-ID: <437145.patch.13243691ae40@nixpkgs.nixlore.dev>
In-Reply-To: <437145@nixpkgs.nixlore.dev>
References: <437145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437145/commits/13243691ae40e91d07f7a4e1eea442b581d0e037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplebayes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simplebayes/default.nix b/pkgs/development/python-modules/simplebayes/default.nix
index cdb3f6998f67..af971a7c1a31 100644
--- a/pkgs/development/python-modules/simplebayes/default.nix
+++ b/pkgs/development/python-modules/simplebayes/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "simplebayes";
-  version = "1.5.8";
+  version = "3.2.0";
   format = "setuptools";
 
   # Use GitHub instead of pypi, because it contains tests.
