From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harmonist: add meta.changelog
Date: Sat, 08 Aug 2026 00:50:29 +0000
Message-ID: <550353.patch.b83e6393c904@nixpkgs.nixlore.dev>
In-Reply-To: <550353@nixpkgs.nixlore.dev>
References: <550353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550353/commits/b83e6393c9045d4972cc480366a74cbe492783d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmonist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/harmonist/package.nix b/pkgs/by-name/ha/harmonist/package.nix
index 15e4c2996cbc..4a79cb375c34 100644
--- a/pkgs/by-name/ha/harmonist/package.nix
+++ b/pkgs/by-name/ha/harmonist/package.nix
@@ -33,6 +33,7 @@ buildGoModule (finalAttrs: {
       management and character building, relying on items and player
       adaptability for character progression.
     '';
+    changelog = "https://codeberg.org/anaseto/harmonist/src/tag/v${finalAttrs.version}/CHANGES.md";
     homepage = "https://harmonist.tuxfamily.org/";
     license = lib.licenses.isc;
     maintainers = [ ];
