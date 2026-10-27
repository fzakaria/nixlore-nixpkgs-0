From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davmail: remove doronbehar from maintainers
Date: Tue, 27 Oct 2026 00:13:26 +0000
Message-ID: <579453.patch.64c1516e0a05@nixpkgs.nixlore.dev>
In-Reply-To: <579453@nixpkgs.nixlore.dev>
References: <579453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579453/commits/64c1516e0a05dc2346a72631dd4d8bc766703b45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davmail/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index ef842389a90f..93644598af2b 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       peterhoeg
-      doronbehar
       shymega
     ];
     platforms = lib.platforms.all;
