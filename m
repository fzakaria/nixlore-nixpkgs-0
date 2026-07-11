From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sl: make use of lib.licenses.sl
Date: Sat, 11 Jul 2026 11:55:45 +0000
Message-ID: <540727.patch.66082f5c69ae@nixpkgs.nixlore.dev>
In-Reply-To: <540727@nixpkgs.nixlore.dev>
References: <540727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540727/commits/66082f5c69ae029ea0c9e71e9be2b2ab43c0af22
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sl/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/sl/package.nix b/pkgs/by-name/sl/sl/package.nix
index bf4503495d65..c7258103c21a 100644
--- a/pkgs/by-name/sl/sl/package.nix
+++ b/pkgs/by-name/sl/sl/package.nix
@@ -32,11 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Steam Locomotive runs across your terminal when you type 'sl'";
     homepage = "http://www.tkl.iis.u-tokyo.ac.jp/~toyoda/index_e.html";
-    license = rec {
-      shortName = "Toyoda Masashi's free software license";
-      fullName = shortName;
-      url = "https://github.com/eyJhb/sl/blob/master/LICENSE";
-    };
+    license = lib.licenses.sl;
     maintainers = with lib.maintainers; [ eyjhb ];
     platforms = lib.platforms.unix;
     mainProgram = "sl";
