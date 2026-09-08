From: "Clover Ison" <clover@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stump: fix meta.platforms
Date: Tue, 08 Sep 2026 21:31:55 +0000
Message-ID: <561429.patch.650dc7513b44@nixpkgs.nixlore.dev>
In-Reply-To: <561429@nixpkgs.nixlore.dev>
References: <561429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561429/commits/650dc7513b44e4192f7d34e6607e28e668c0130b
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index a7779c454e01..962e781070a1 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://stumpapp.dev/";
     description = "A free and open source comics, manga and digital book server with OPDS support";
     license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.all;
     mainProgram = "stump_server";
     maintainers = with lib.maintainers; [
       jvanbruegge
