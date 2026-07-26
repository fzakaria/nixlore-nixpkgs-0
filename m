From: "Apollo-sudo767" <fireshifter767@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] joplin-server: init at 3.7.1
Date: Sun, 26 Jul 2026 17:29:26 +0000
Message-ID: <546014.patch.132994084068@nixpkgs.nixlore.dev>
In-Reply-To: <546014@nixpkgs.nixlore.dev>
References: <546014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546014/commits/1329940840687e623f43a83412959134cedf1d34
X-GitHub-Login: Apollo-sudo767
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-server/package.nix b/pkgs/by-name/jo/joplin-server/package.nix
index 2d2013c5ce13..02d181acc762 100644
--- a/pkgs/by-name/jo/joplin-server/package.nix
+++ b/pkgs/by-name/jo/joplin-server/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Joplin Synchronization Server";
     homepage = "https://joplinapp.org/";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ Apollo-sudo767 ];
     mainProgram = "joplin-server";
     platforms = [ "x86_64-linux" ];
