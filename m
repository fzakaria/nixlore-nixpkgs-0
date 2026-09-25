From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] obexd: fix homepage
Date: Fri, 25 Sep 2026 22:34:08 +0000
Message-ID: <566990.patch.40095dfa1f57@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/40095dfa1f57f7c998f5de7990b46c99aa20574f
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obexd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obexd/package.nix b/pkgs/by-name/ob/obexd/package.nix
index eb20f172618f..98b6cd9e8ace 100644
--- a/pkgs/by-name/ob/obexd/package.nix
+++ b/pkgs/by-name/ob/obexd/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   meta = {
-    homepage = "https://www.bluez.org/";
+    homepage = "https://bluez.github.io/";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3;
   };
