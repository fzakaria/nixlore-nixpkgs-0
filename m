From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] sequelpro: fix homepage
Date: Sat, 26 Sep 2026 10:20:39 +0000
Message-ID: <567133.patch.c260400540ef@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/c260400540ef9d46cd8cafc66fc4a76d10b29ad2
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequelpro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sequelpro/package.nix b/pkgs/by-name/se/sequelpro/package.nix
index 8ded5e56349a..ac602b82d48f 100644
--- a/pkgs/by-name/se/sequelpro/package.nix
+++ b/pkgs/by-name/se/sequelpro/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "MySQL database management for macOS";
-    homepage = "http://www.sequelpro.com/";
+    homepage = "https://github.com/sequelpro/sequelpro";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
   };
