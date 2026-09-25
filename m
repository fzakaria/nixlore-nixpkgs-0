From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] scmccid: remove homepage
Date: Fri, 25 Sep 2026 21:51:07 +0000
Message-ID: <566973.patch.32579fb06e10@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/32579fb06e10b9bdca181c8c92ae0cdc91df8256
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scmccid/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sc/scmccid/package.nix b/pkgs/by-name/sc/scmccid/package.nix
index 6c9b0922318a..bef07fdce6e0 100644
--- a/pkgs/by-name/sc/scmccid/package.nix
+++ b/pkgs/by-name/sc/scmccid/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://support.identiv.com/products";
     description = "PCSC drivers for linux, for the SCM SCR3310 v2.0 card and others";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
