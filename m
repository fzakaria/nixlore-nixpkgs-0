From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gftp: fix license
Date: Tue, 22 Sep 2026 15:51:27 +0000
Message-ID: <565900.patch.e8a13c5d2c98@nixpkgs.nixlore.dev>
In-Reply-To: <565900@nixpkgs.nixlore.dev>
References: <565900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565900/commits/e8a13c5d2c98f4a7c7d0aa07bb942052a40402f7
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/gf/gftp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
index 1bb023756a27..7015fa8442cc 100644
--- a/pkgs/by-name/gf/gftp/package.nix
+++ b/pkgs/by-name/gf/gftp/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/masneyb/gftp";
     description = "GTK-based multithreaded FTP client for *nix-based machines";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.mit;
     maintainers = [ lib.maintainers.haylin ];
     platforms = lib.platforms.unix;
     mainProgram = "gftp";
