From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pipeline: add normalcea as maintainer
Date: Mon, 05 Jan 2026 14:15:53 +0000
Message-ID: <477165.patch.3a0c99328d20@nixpkgs.nixlore.dev>
In-Reply-To: <477165@nixpkgs.nixlore.dev>
References: <477165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477165/commits/3a0c99328d2006e82e6fe0f303e619c61cb38dbd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f9b6f8d15d0c567cabb072d511c779c6c971310)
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
