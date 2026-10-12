From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-parser: 8.13.1 -> 8.13.2
Date: Mon, 12 Oct 2026 13:06:23 +0000
Message-ID: <573188.patch.df9cfe6dc468@nixpkgs.nixlore.dev>
In-Reply-To: <573188@nixpkgs.nixlore.dev>
References: <573188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573188/commits/df9cfe6dc468a46f095e433b2994c9854487a8a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index 9e91627bc5ec..a9f294b8cf23 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-parser";
-  version = "8.13.1";
+  version = "8.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = finalAttrs.version;
-    hash = "sha256-wQxOcdowzo8pDRH0iT851ZRYehDUqsCI2W6f2eQQbFA=";
+    hash = "sha256-+r6ksbIdLxflCFCmiCTQEuUY5J9TeRFaLVjPQ3O35gE=";
   };
 
   pythonRelaxDeps = [ "regex" ];
