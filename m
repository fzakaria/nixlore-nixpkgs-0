From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/35] python3Packages.helper: fix homepage
Date: Fri, 25 Sep 2026 22:02:42 +0000
Message-ID: <566979.patch.1528d066e523@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/1528d066e523ea95bb891d9f26534aeb1e3c072d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/helper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/helper/default.nix b/pkgs/development/python-modules/helper/default.nix
index 12cdd3ac1d15..2ebf33e32ae6 100644
--- a/pkgs/development/python-modules/helper/default.nix
+++ b/pkgs/development/python-modules/helper/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Development library for quickly writing configurable applications and daemons";
-    homepage = "https://helper.readthedocs.org/";
+    homepage = "https://github.com/gmr/helper";
     license = lib.licenses.bsd3;
   };
 }
