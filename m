From: =?utf-8?q?Filip_Kokosi=C5=84ski?= <filip@kokosinski.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tonelib-zoom: add fkokosinski as maintainer
Date: Tue, 29 Sep 2026 19:19:46 +0000
Message-ID: <568355.patch.c39bf06e4634@nixpkgs.nixlore.dev>
In-Reply-To: <568355@nixpkgs.nixlore.dev>
References: <568355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568355/commits/c39bf06e4634d96628613cd89d038c639002fd08
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tonelib-zoom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index a1dc82ebf3d6..924ccbca1d9d 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     homepage = "https://tonelib.net/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fkokosinski ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ToneLib-Zoom";
   };
