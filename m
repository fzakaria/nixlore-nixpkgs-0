From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pipeline: add normalcea as maintainer
Date: Fri, 12 Dec 2025 23:09:29 +0000
Message-ID: <470280.patch.6f9b6f8d15d0@nixpkgs.nixlore.dev>
In-Reply-To: <470280@nixpkgs.nixlore.dev>
References: <470280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470280/commits/6f9b6f8d15d0c567cabb072d511c779c6c971310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeline/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index a1ef37c6b805..3895c27dcc07 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -95,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mobile.schmidhuberj.de/pipeline";
     mainProgram = "tubefeeder";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = with lib.maintainers; [
+      chuangzhu
+      normalcea
+    ];
     platforms = lib.platforms.linux;
   };
 })
