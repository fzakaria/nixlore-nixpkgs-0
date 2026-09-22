From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnmon: 0.3.4 -> 0.3.6
Date: Tue, 22 Sep 2026 10:57:28 +0000
Message-ID: <565813.patch.3abb901b8e19@nixpkgs.nixlore.dev>
In-Reply-To: <565813@nixpkgs.nixlore.dev>
References: <565813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565813/commits/3abb901b8e19682db5ac08507d54ea130dca6b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rn/rnmon/package.nix b/pkgs/by-name/rn/rnmon/package.nix
index b14cb478278c..03a170e6d61f 100644
--- a/pkgs/by-name/rn/rnmon/package.nix
+++ b/pkgs/by-name/rn/rnmon/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rnmon";
-  version = "0.3.4";
+  version = "0.3.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "lbatalha";
     repo = "rnmon";
     tag = finalAttrs.version;
-    hash = "sha256-3ou2F8ePKzh6g63X0l9iX1fTSVe9misGBkPlCUEWpiU=";
+    hash = "sha256-Pu7kd9CUoHRWnmzrF9NSeqXxN7CRDFQslS+j3M7iNGQ=";
   };
 
   build-system = [
