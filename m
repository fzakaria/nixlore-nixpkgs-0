From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kilo: 7.3.40 -> 7.8.27
Date: Wed, 14 Oct 2026 21:01:53 +0000
Message-ID: <574143.patch.e971545d53db@nixpkgs.nixlore.dev>
In-Reply-To: <574143@nixpkgs.nixlore.dev>
References: <574143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574143/commits/e971545d53dbb302153f122828685ff2af6f17e0
X-GitHub-Login: Malpiszonekx4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 0e7525b2239f..b9830e59847e 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -17,13 +17,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kilo";
-  version = "7.3.40";
+  version = "7.8.27";
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
     repo = "kilocode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jw2C8C7dFPwOGp8tg6ewcRXdVsJEDDFSe+xuF86Xwfc=";
+    hash = "sha256-xbCJNC8hLrX4lX+ECoTvdew7C+xONxhHVQdE6b3lxKM=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -70,7 +70,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-Defmk7fN49UQtBpmWIFGnUiPlBpJtLp+8QaFFQCAY8k=";
+    outputHash = "sha256-Xhpd7CEUEzYm+A6oadupBflk1Lh72RGzAAxTPiiqcmE=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
