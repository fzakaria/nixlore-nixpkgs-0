From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.colorlover: fix meta.homepage URL
Date: Mon, 08 Jun 2026 12:55:17 +0000
Message-ID: <529517.patch.bd21c7150388@nixpkgs.nixlore.dev>
In-Reply-To: <529517@nixpkgs.nixlore.dev>
References: <529517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529517/commits/bd21c7150388615fd7bbf6a870aafd1c2d496a91
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorlover/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colorlover/default.nix b/pkgs/development/python-modules/colorlover/default.nix
index bbb654cf4dea..1a22b37d4b02 100644
--- a/pkgs/development/python-modules/colorlover/default.nix
+++ b/pkgs/development/python-modules/colorlover/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "colorlover" ];
 
   meta = {
-    homepage = "https://github.com/jackparmer/colorlover";
+    homepage = "https://github.com/plotly/colorlover";
     description = "Color scales in Python for humans";
     license = lib.licenses.mit;
     maintainers = [ ];
