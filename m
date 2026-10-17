From: "Bas van den Wollenberg" <hi@bas.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi: add brw as maintainer
Date: Sat, 17 Oct 2026 15:17:20 +0000
Message-ID: <575301.patch.6d63fa8f3f4e@nixpkgs.nixlore.dev>
In-Reply-To: <575301@nixpkgs.nixlore.dev>
References: <575301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575301/commits/6d63fa8f3f4e1428c34a9b69cdb133c6ce1d64d4
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivaldi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index fb59a5ebfc3f..54163503a6d4 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -231,6 +231,7 @@ stdenv.mkDerivation rec {
       marcusramberg
       max06
       wineee
+      brw
     ];
     platforms = [
       "x86_64-linux"
