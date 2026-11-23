From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uncalled-for: 0.6.1 -> 0.6.2
Date: Mon, 23 Nov 2026 07:30:54 +0000
Message-ID: <591995.patch.a32d826fa556@nixpkgs.nixlore.dev>
In-Reply-To: <591995@nixpkgs.nixlore.dev>
References: <591995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591995/commits/a32d826fa55666382f5ccc706b2760a0bc4484d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncalled-for/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uncalled-for/default.nix b/pkgs/development/python-modules/uncalled-for/default.nix
index 403b7dd03dd0..2f7ca9c3e2bb 100644
--- a/pkgs/development/python-modules/uncalled-for/default.nix
+++ b/pkgs/development/python-modules/uncalled-for/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uncalled-for";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "uncalled-for";
     tag = finalAttrs.version;
-    hash = "sha256-Gb7WN5uWqMpIE8CRMf1eJWxrr9Mjue1iN63xHKLW/q4=";
+    hash = "sha256-2QW1bVAd//sj+ppipjD/EoMPnV3EWlrW0rNtHZgqw3M=";
   };
 
   build-system = [
