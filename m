From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fanficfare: 4.54.0 -> 4.57.0
Date: Mon, 02 Mar 2026 07:37:19 +0000
Message-ID: <495730.patch.d67f2580305d@nixpkgs.nixlore.dev>
In-Reply-To: <495730@nixpkgs.nixlore.dev>
References: <495730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495730/commits/d67f2580305d65471b21af9f1529cd1a35755415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fanficfare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fanficfare/package.nix b/pkgs/by-name/fa/fanficfare/package.nix
index a6326c62baaf..87a51955132f 100644
--- a/pkgs/by-name/fa/fanficfare/package.nix
+++ b/pkgs/by-name/fa/fanficfare/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fanficfare";
-  version = "4.54.0";
+  version = "4.57.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Pypts27ksSx8r+nLo3wup2ltbcayJ91VyF2+JchrE2c=";
+    hash = "sha256-LdZHbUGIHhLgUUlhHkA/IkkQtdJCd8QzU77iif3vI6c=";
   };
 
   nativeBuildInputs = with python3Packages; [
