From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unicode-idna: update license
Date: Tue, 04 Aug 2026 13:10:18 +0000
Message-ID: <549138.patch.1f49ad2662c7@nixpkgs.nixlore.dev>
In-Reply-To: <549138@nixpkgs.nixlore.dev>
References: <549138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549138/commits/1f49ad2662c763c0a8abf1e17ee5a85d23e5f3c8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-idna/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicode-idna/package.nix b/pkgs/by-name/un/unicode-idna/package.nix
index 0f81cdfc380e..de49cfd9219d 100644
--- a/pkgs/by-name/un/unicode-idna/package.nix
+++ b/pkgs/by-name/un/unicode-idna/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Unicode IDNA compatible processing data";
     homepage = "http://www.unicode.org/reports/tr46/";
-    license = lib.licenses.unicode-dfs-2016;
+    license = lib.licenses.unicode-30;
     maintainers = with lib.maintainers; [ jopejoe1 ];
     platforms = lib.platforms.all;
   };
