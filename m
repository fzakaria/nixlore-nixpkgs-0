From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tt-flash: 4.1.0 -> 4.2.0
Date: Wed, 04 Nov 2026 03:07:30 +0000
Message-ID: <582969.patch.003f8020e0d9@nixpkgs.nixlore.dev>
In-Reply-To: <582969@nixpkgs.nixlore.dev>
References: <582969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582969/commits/003f8020e0d95c67f855598af3d940261a501e05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tt-flash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tt-flash/default.nix b/pkgs/development/python-modules/tt-flash/default.nix
index a8d727359504..07427ed5beba 100644
--- a/pkgs/development/python-modules/tt-flash/default.nix
+++ b/pkgs/development/python-modules/tt-flash/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tt-flash";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tenstorrent";
     repo = "tt-flash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7ImAI+A229NzNECu3dL6WvsPO0cn8Id/p8/QqyvZ/H8=";
+    hash = "sha256-rA1U5smOwWWeS9Kxq1udjS9LyqWsT8UV5k3NewDfahQ=";
   };
 
   pythonRelaxDeps = [
