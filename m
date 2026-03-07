From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resources: add graysontinker as maintainer
Date: Sat, 07 Mar 2026 04:20:59 +0000
Message-ID: <497445.patch.7c6370f5cac2@nixpkgs.nixlore.dev>
In-Reply-To: <497445@nixpkgs.nixlore.dev>
References: <497445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497445/commits/7c6370f5cac2cc01dd92804632cb0dc073d441c6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resources/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index b7c5b6de44a6..e246a11f51c2 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       lukas-heiligenbrunner
       ewuuwe
+      graysontinker
     ];
     teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.linux;
