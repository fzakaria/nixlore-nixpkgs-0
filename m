From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaidx: 0.9.0.4 -> 0.9.2.1
Date: Wed, 28 Oct 2026 04:56:25 +0000
Message-ID: <579926.patch.805cd8f55d72@nixpkgs.nixlore.dev>
In-Reply-To: <579926@nixpkgs.nixlore.dev>
References: <579926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579926/commits/805cd8f55d721cf6c4701c1756fb7642e6b820b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaidx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index 2775a288e444..95a3c64d19fd 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaidx";
-  version = "0.9.0.4";
+  version = "0.9.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdshw5";
     repo = "pyfaidx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hefRqpI9xzlfdUbr8mpQ6I1+EGAmS50f28avbtRMlSk=";
+    hash = "sha256-ewlOW41XU7EwggJ7/WDFW/zptDm97zThYPcAFWOFRuA=";
   };
 
   build-system = [
