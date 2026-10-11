From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unpackerr: add connor-grady as maintainer
Date: Sun, 11 Oct 2026 07:20:49 +0000
Message-ID: <572725.patch.474b30942198@nixpkgs.nixlore.dev>
In-Reply-To: <572725@nixpkgs.nixlore.dev>
References: <572725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572725/commits/474b30942198e33e65a579738f957371d4e94f52
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpackerr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index 7ccf89ca63dd..0eb2e882ee70 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
     homepage = "https://unpackerr.zip/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ connor-grady ];
     license = lib.licenses.mit;
     mainProgram = "unpackerr";
   };
