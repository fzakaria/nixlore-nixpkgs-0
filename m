From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] libsieve: fix homepage
Date: Sat, 26 Sep 2026 10:22:16 +0000
Message-ID: <567134.patch.849a1ca67b91@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/849a1ca67b914efbfbae44217876c01712adf9bd
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsieve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsieve/package.nix b/pkgs/by-name/li/libsieve/package.nix
index 5b21c3cba574..20f49ed919c8 100644
--- a/pkgs/by-name/li/libsieve/package.nix
+++ b/pkgs/by-name/li/libsieve/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Interpreter for RFC 3028 Sieve and various extensions";
-    homepage = "http://sodabrew.com/libsieve/";
+    homepage = "https://github.com/sodabrew/libsieve";
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.unix;
   };
