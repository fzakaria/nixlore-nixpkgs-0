From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcsxcad: fix license
Date: Mon, 12 Oct 2026 15:51:43 +0000
Message-ID: <573254.patch.3c0a6bf51914@nixpkgs.nixlore.dev>
In-Reply-To: <573254@nixpkgs.nixlore.dev>
References: <573254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573254/commits/3c0a6bf51914a35c12c64134c991e63fe23debd6
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/qc/qcsxcad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qc/qcsxcad/package.nix b/pkgs/by-name/qc/qcsxcad/package.nix
index 00035bb2c64a..f5f9a9fd08eb 100644
--- a/pkgs/by-name/qc/qcsxcad/package.nix
+++ b/pkgs/by-name/qc/qcsxcad/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Qt library for CSXCAD";
     homepage = "https://github.com/thliebig/QCSXCAD";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ matthuszagh ];
     platforms = lib.platforms.linux;
   };
