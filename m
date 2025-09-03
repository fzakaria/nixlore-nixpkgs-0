From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/53] megam: switch to unfree
Date: Wed, 03 Sep 2025 21:24:04 +0000
Message-ID: <439982.patch.1161656c3605@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/1161656c360594c975584778f5f110699fea0156
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/megam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
index 1199a7b71ca9..d7df4da69b12 100644
--- a/pkgs/applications/science/misc/megam/default.nix
+++ b/pkgs/applications/science/misc/megam/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
       almost every other maxent package out there.
     '';
     homepage = "http://www.umiacs.umd.edu/~hal/megam";
-    license = "non-commercial";
+    license = lib.licenses.unfree;
     maintainers = with maintainers; [ leixb ];
     platforms = platforms.unix;
   };
