From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.rawkit: fix homepage
Date: Sun, 20 Sep 2026 03:09:04 +0000
Message-ID: <565116.patch.d1d32f25c99f@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/d1d32f25c99fd8c8eb7e2307d5a5009c1f6e69f7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rawkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rawkit/default.nix b/pkgs/development/python-modules/rawkit/default.nix
index eae89d508da0..ec1191875a27 100644
--- a/pkgs/development/python-modules/rawkit/default.nix
+++ b/pkgs/development/python-modules/rawkit/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "CTypes based LibRaw bindings for Python";
-    homepage = "https://rawkit.readthedocs.org/";
+    homepage = "https://rawkit.readthedocs.io/";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
