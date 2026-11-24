From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmlindent: add kamadorueda to maintainers
Date: Tue, 24 Nov 2026 18:11:53 +0000
Message-ID: <592665.patch.dce7243033fd@nixpkgs.nixlore.dev>
In-Reply-To: <592665@nixpkgs.nixlore.dev>
References: <592665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592665/commits/dce7243033fdd551d8add0370d968d0da110b205
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/xm/xmlindent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmlindent/package.nix b/pkgs/by-name/xm/xmlindent/package.nix
index f74afa834834..e5d6d5f9dc5b 100644
--- a/pkgs/by-name/xm/xmlindent/package.nix
+++ b/pkgs/by-name/xm/xmlindent/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xmlindent.sourceforge.net/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
