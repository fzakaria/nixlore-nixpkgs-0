From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopengl: 3.1.10 -> 4.0.0a1
Date: Sat, 18 Jul 2026 21:02:35 +0000
Message-ID: <543318.patch.83068c46d4de@nixpkgs.nixlore.dev>
In-Reply-To: <543318@nixpkgs.nixlore.dev>
References: <543318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543318/commits/83068c46d4de32ef4d66459f9ab48055332bf26b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopengl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index 45c51b847d29..16006f448fdd 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyopengl";
-  version = "3.1.10";
+  version = "4.0.0a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mcfletch";
     repo = "pyopengl";
     tag = finalAttrs.version;
-    hash = "sha256-U/7J3EoxKHp/dR2LAzTiwR5wcjZbUBuT5Dt3c76xxj4=";
+    hash = "sha256-EcqwafnivM93cF4CPhtKWR5pRuzPih5nzoDPQpxfMXc=";
   };
 
   patches = lib.optionals (finalAttrs.passthru.runtimeLibs != [ ]) [
