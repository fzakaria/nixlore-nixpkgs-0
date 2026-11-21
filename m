From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactrix: 0.5.0 -> 0.6.0
Date: Sat, 21 Nov 2026 17:01:53 +0000
Message-ID: <591378.patch.b4aeca72d2cd@nixpkgs.nixlore.dev>
In-Reply-To: <591378@nixpkgs.nixlore.dev>
References: <591378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591378/commits/b4aeca72d2cd5a499e0d064138f87e1f35ae0492
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactrix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
index 437d157eb628..6b55f9dcdb75 100644
--- a/pkgs/by-name/ma/mactrix/package.nix
+++ b/pkgs/by-name/ma/mactrix/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mactrix";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchurl {
     url = "https://github.com/viktorstrate/mactrix/releases/download/v${version}/Mactrix.app.zip";
-    hash = "sha256-siBdw6g0llaoE2g+N7193idyaIR/Iw5vjYrjW9cxbdc=";
+    hash = "sha256-Pjg1tjK6KWLA9BK9dlml4QUOfgO54PwUyCDs/gykvKA=";
   };
 
   strictDeps = true;
