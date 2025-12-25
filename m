From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgsf: fix homepage, add changelog
Date: Thu, 25 Dec 2025 15:14:00 +0000
Message-ID: <474133.patch.795bd6d51390@nixpkgs.nixlore.dev>
In-Reply-To: <474133@nixpkgs.nixlore.dev>
References: <474133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474133/commits/795bd6d513905cd07e82b897074acf8de7802c4b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgsf/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index 4b62c9e28ca6..e27be5d3e91a 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -92,7 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "GNOME's Structured File Library";
-    homepage = "https://www.gnome.org/projects/libgsf";
+    homepage = "https://gitlab.gnome.org/GNOME/libgsf";
+    changelog = "https://gitlab.gnome.org/GNOME/libgsf/-/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ lovek323 ];
     platforms = lib.platforms.unix;
