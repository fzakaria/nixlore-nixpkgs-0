From: "Nick Fraser" <icanlosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hypothesis: update source hash
Date: Sun, 22 Nov 2026 11:15:10 +0000
Message-ID: <591699.patch.ac46a0010fdd@nixpkgs.nixlore.dev>
In-Reply-To: <591699@nixpkgs.nixlore.dev>
References: <591699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591699/commits/ac46a0010fdd2c2b7a2a531b11ea5e6273843cd0
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index f31279b145e4..321d5013677c 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cTwSfuEDzUJIZgBCrnq3kHpi1IFBJpHl9uoMq+5pUxI=";
+    hash = "sha256-5WtGDBRpOZsi4PUW1ZGGruDklKYYET12ka5L8TbcjzQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hypothesis";
