From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] paratype-pt-serif: use custom license
Date: Sat, 04 Oct 2025 14:58:19 +0000
Message-ID: <448555.patch.201c1fd600ff@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/201c1fd600ff3107e6081022acbc034448a1559e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratype-pt-serif/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paratype-pt-serif/package.nix b/pkgs/by-name/pa/paratype-pt-serif/package.nix
index 86732b19d737..eb20bf598f7c 100644
--- a/pkgs/by-name/pa/paratype-pt-serif/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-serif/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
     homepage = "http://www.paratype.ru/public/";
     description = "Open Paratype font";
 
-    license = "Open Paratype license";
+    license = lib.licenses.paratype;
     # no commercial distribution of the font on its own
     # must rename on modification
     # http://www.paratype.ru/public/pt_openlicense.asp
