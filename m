From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmatekbd: fix license
Date: Fri, 09 Oct 2026 16:56:20 +0000
Message-ID: <572184.patch.ab6811064482@nixpkgs.nixlore.dev>
In-Reply-To: <572184@nixpkgs.nixlore.dev>
References: <572184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572184/commits/ab681106448250caa5f1bd6931f9deb8f5b1f4c1
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/li/libmatekbd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmatekbd/package.nix b/pkgs/by-name/li/libmatekbd/package.nix
index 7af06f9df0f4..7545b308fbac 100644
--- a/pkgs/by-name/li/libmatekbd/package.nix
+++ b/pkgs/by-name/li/libmatekbd/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Keyboard management library for MATE";
     homepage = "https://github.com/mate-desktop/libmatekbd";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
     teams = [ lib.teams.mate ];
   };
