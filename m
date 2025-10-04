From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] unifont_upper: write the licenses directly and not a link
Date: Sat, 04 Oct 2025 14:58:33 +0000
Message-ID: <448555.patch.005febf827dc@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/005febf827dc0a775a1c926e7a0b04b515a1540f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifont_upper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unifont_upper/package.nix b/pkgs/by-name/un/unifont_upper/package.nix
index bb7453f5d53c..ef2185843d8e 100644
--- a/pkgs/by-name/un/unifont_upper/package.nix
+++ b/pkgs/by-name/un/unifont_upper/package.nix
@@ -28,7 +28,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://unifoundry.com/unifont/";
 
     # Basically GPL2+ with font exception.
-    license = "https://unifoundry.com/LICENSE.txt";
+    license = with lib.licenses; [
+      gpl2Plus
+      fontException
+    ];
     maintainers = [ maintainers.mathnerd314 ];
     platforms = platforms.all;
   };
