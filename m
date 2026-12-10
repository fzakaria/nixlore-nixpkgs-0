From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/bi/bitwig-studio-beta/package.nix
Date: Thu, 10 Dec 2026 17:36:01 +0000
Message-ID: <600436.patch.5789ec92907d@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/5789ec92907dd6d9060c8be3ef4431afc8c99fe1
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eleina Mironia <ellie@eleina.dev>
---
 pkgs/by-name/bi/bitwig-studio-beta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
index b4f0fb43f337..2edc72a580bf 100644
--- a/pkgs/by-name/bi/bitwig-studio-beta/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
@@ -43,7 +43,7 @@
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   pname = "bitwig-studio-beta";
-  version = "6.2%20Beta%201";
+  version = "6.2-beta1";
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
