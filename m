From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jug: 2.6.0 -> 2.7.0
Date: Tue, 27 Oct 2026 12:16:50 +0000
Message-ID: <579638.patch.29814074d684@nixpkgs.nixlore.dev>
In-Reply-To: <579638@nixpkgs.nixlore.dev>
References: <579638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579638/commits/29814074d684b8204cb64f0cafe900325dcebb6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jug/default.nix b/pkgs/development/python-modules/jug/default.nix
index 73f357575a4f..fad6ad68e8e3 100644
--- a/pkgs/development/python-modules/jug/default.nix
+++ b/pkgs/development/python-modules/jug/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jug";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "luispedro";
     repo = "jug";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B+s+GsK3/YqmS2wGDMW+ClhMWubKjXc6f5TkGtpu8Rk=";
+    hash = "sha256-lrOmftZCW0IgVTB8MlTEEmU/F0UgFANzwSB1YQCS8rE=";
   };
 
   build-system = [ setuptools ];
