From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libspiro: add meta.changelog
Date: Wed, 09 Dec 2026 13:18:38 +0000
Message-ID: <599826.patch.2126b20e5055@nixpkgs.nixlore.dev>
In-Reply-To: <599826@nixpkgs.nixlore.dev>
References: <599826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599826/commits/2126b20e5055ffa72f78c8ca4e251d2de8808cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspiro/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libspiro/package.nix b/pkgs/by-name/li/libspiro/package.nix
index 6defdf9ec17f..be88bc142c7e 100644
--- a/pkgs/by-name/li/libspiro/package.nix
+++ b/pkgs/by-name/li/libspiro/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library that simplifies the drawing of beautiful curves";
     homepage = "https://github.com/fontforge/libspiro";
+    changelog = "https://github.com/fontforge/libspiro/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.erictapen ];
   };
