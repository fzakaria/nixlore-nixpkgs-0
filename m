From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.salib: 1.5.2 -> 1.6.0
Date: Tue, 22 Sep 2026 23:05:32 +0000
Message-ID: <566032.patch.e8ca43496528@nixpkgs.nixlore.dev>
In-Reply-To: <566032@nixpkgs.nixlore.dev>
References: <566032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566032/commits/e8ca43496528cd31b8b29e418065b327ce7eda59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/salib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/salib/default.nix b/pkgs/development/python-modules/salib/default.nix
index 6f5c1052725f..95786a0d418a 100644
--- a/pkgs/development/python-modules/salib/default.nix
+++ b/pkgs/development/python-modules/salib/default.nix
@@ -14,12 +14,12 @@
 let
   finalAttrs = {
     pname = "salib";
-    version = "1.5.2";
+    version = "1.6.0";
     pyproject = true;
 
     src = fetchPypi {
       inherit (finalAttrs) pname version;
-      hash = "sha256-qO7txOh88HD370ULds3s0SDR5cYCqcNYVex3d1kflJ8=";
+      hash = "sha256-Ei0lgWE3pQtelyogbecRiWHiAqb7CSLZ7IdP1J/bv18=";
     };
 
     build-system = [
