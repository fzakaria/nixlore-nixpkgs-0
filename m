From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.volvocarsapi: 0.5.0 -> 0.6.0
Date: Sat, 21 Nov 2026 05:47:48 +0000
Message-ID: <591176.patch.04e6b7e7b944@nixpkgs.nixlore.dev>
In-Reply-To: <591176@nixpkgs.nixlore.dev>
References: <591176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591176/commits/04e6b7e7b944f63003a63cc81b82aca7f9786814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volvocarsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index 8b32e382effc..29999b158788 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "volvocarsapi";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thomasddn";
     repo = "volvo-cars-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KxDgtGe7SrrYdj+dT4/C/xH85mkih9PDzFxj6QqFleU=";
+    hash = "sha256-vAbsgyzvndLATIKLxtiVk5+Xgc8o94LK+5q5SPlGz6s=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
