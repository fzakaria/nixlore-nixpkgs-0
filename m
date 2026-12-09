From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fping: 5.5 -> 5.6
Date: Wed, 09 Dec 2026 13:11:21 +0000
Message-ID: <599823.patch.69a090ad40b9@nixpkgs.nixlore.dev>
In-Reply-To: <599823@nixpkgs.nixlore.dev>
References: <599823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599823/commits/69a090ad40b971ebbe422037d6cf3bd87b7ea01e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fping/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fping/package.nix b/pkgs/by-name/fp/fping/package.nix
index 2fe6932db5aa..fd4b8a2eb887 100644
--- a/pkgs/by-name/fp/fping/package.nix
+++ b/pkgs/by-name/fp/fping/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fping";
-  version = "5.5";
+  version = "5.6";
 
   src = fetchurl {
     url = "https://www.fping.org/dist/fping-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FcTjK2xV/xBbr+A+jJHHyhsu2jG/mnEnMmu4eIfuGP4=";
+    hash = "sha256-+1oV4a1c6PKHOD2YW6GIGMg9JGDHpd9PZbI2IwADXZM=";
   };
 
   configureFlags = [
