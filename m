From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emerge: 2.8.2 -> 2.8.9
Date: Tue, 01 Sep 2026 17:09:28 +0000
Message-ID: <558853.patch.0c35fe332508@nixpkgs.nixlore.dev>
In-Reply-To: <558853@nixpkgs.nixlore.dev>
References: <558853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558853/commits/0c35fe3325089ad4cb47f25f8704b12171f81aa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emerge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
index c95d29caaee0..5a55d0e8261c 100644
--- a/pkgs/development/python-modules/emerge/default.nix
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -63,7 +63,7 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "emerge";
-  version = "2.8.2";
+  version = "2.8.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -71,7 +71,7 @@ buildPythonPackage (finalAttrs: {
     owner = "FennisRobert";
     repo = "EMerge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wxJeSiHfYTY7mRll8cxJSpdciun+uw5V7FLTUKuHu28=";
+    hash = "sha256-2w6PZUT0gE50nZ9MfpFkGjx1UQJEqYso9Mm2rfJK08w=";
   };
 
   postPatch = ''
