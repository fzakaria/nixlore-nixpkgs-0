From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.907 -> 2.25.909
Date: Sat, 05 Dec 2026 14:13:10 +0000
Message-ID: <597944.patch.cfa8e6a9fd27@nixpkgs.nixlore.dev>
In-Reply-To: <597944@nixpkgs.nixlore.dev>
References: <597944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597944/commits/cfa8e6a9fd27bad39355c010780f2b46af837b77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 33042365f9ba..b7423946ca55 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.907";
+  version = "2.25.909";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-lTFZu6JCMCiaBpl3qXxPiLIYeHzcJoyTKIatIzq74OU=";
+    hash = "sha256-l1vr92vuVUWk3h4A6kPaGMR2LRuPnthumwJPIWR4mII=";
   };
 
   postPatch = ''
