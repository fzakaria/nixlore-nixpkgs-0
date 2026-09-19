From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfxr-qt: fix license
Date: Sat, 19 Sep 2026 09:12:52 +0000
Message-ID: <564847.patch.7c5c60b3a005@nixpkgs.nixlore.dev>
In-Reply-To: <564847@nixpkgs.nixlore.dev>
References: <564847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564847/commits/7c5c60b3a005d4dbe3c19998041f9d7735fbaab6
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/sf/sfxr-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sf/sfxr-qt/package.nix b/pkgs/by-name/sf/sfxr-qt/package.nix
index f98e984f2bb2..b670fde15e1f 100644
--- a/pkgs/by-name/sf/sfxr-qt/package.nix
+++ b/pkgs/by-name/sf/sfxr-qt/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/agateau/sfxr-qt";
     description = "Sound effect generator, QtQuick port of sfxr";
     mainProgram = "sfxr-qt";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.linux;
   };
