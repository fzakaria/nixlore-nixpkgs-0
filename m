From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cfn-flip: 1.3.0 -> dist/cfn_flip-1.3.0.tar.gz
Date: Fri, 29 May 2026 17:21:31 +0000
Message-ID: <525654.patch.2ca6a8c6fbf1@nixpkgs.nixlore.dev>
In-Reply-To: <525654@nixpkgs.nixlore.dev>
References: <525654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525654/commits/2ca6a8c6fbf15acbdd99dec3e30422fe6864ff58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-flip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cfn-flip/default.nix b/pkgs/development/python-modules/cfn-flip/default.nix
index 0f8f92da4fde..4e3ea0a4fd09 100644
--- a/pkgs/development/python-modules/cfn-flip/default.nix
+++ b/pkgs/development/python-modules/cfn-flip/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "cfn-flip";
-  version = "1.3.0";
+  version = "dist/cfn_flip-1.3.0.tar.gz";
   format = "setuptools";
 
   src = fetchFromGitHub {
