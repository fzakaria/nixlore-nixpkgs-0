From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phonopy: 4.4.0 -> 4.6.0
Date: Fri, 25 Sep 2026 11:16:20 +0000
Message-ID: <566815.patch.a9c15bd48925@nixpkgs.nixlore.dev>
In-Reply-To: <566815@nixpkgs.nixlore.dev>
References: <566815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566815/commits/a9c15bd489251d562be5372151f0685b94d7ff51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phonopy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
index bb707cd2664a..c596719a907b 100644
--- a/pkgs/development/python-modules/phonopy/default.nix
+++ b/pkgs/development/python-modules/phonopy/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonopy";
-  version = "4.4.0";
+  version = "4.6.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "phonopy";
     repo = "phonopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w31B4/o/lo/0LIfrn7DR2cJ2OY6Pfe4zAMgcQfJ2q1g=";
+    hash = "sha256-VyMkvanIdytslvkH+r+7XewilbxJjX9OSebjqRh4s5k=";
   };
 
   postPatch = ''
