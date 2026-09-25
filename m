From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] quattrocento: remove homepage
Date: Fri, 25 Sep 2026 22:34:20 +0000
Message-ID: <566993.patch.2a59030f9dee@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/2a59030f9deea18d07611452e5c5749d5269d7a4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quattrocento/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/quattrocento/package.nix b/pkgs/by-name/qu/quattrocento/package.nix
index 6963945f65eb..728f4bc4089e 100644
--- a/pkgs/by-name/qu/quattrocento/package.nix
+++ b/pkgs/by-name/qu/quattrocento/package.nix
@@ -23,7 +23,6 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://www.impallari.com/quattrocento/";
     description = "Classic, elegant, sober and strong serif typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
