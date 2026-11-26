From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 2.0.3 -> 2.0.4
Date: Thu, 26 Nov 2026 18:49:53 +0000
Message-ID: <593764.patch.2d6bf3c01db6@nixpkgs.nixlore.dev>
In-Reply-To: <593764@nixpkgs.nixlore.dev>
References: <593764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593764/commits/2d6bf3c01db636d62751e1afb943cb19105e5429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liferea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index dceceae34e96..65b7a810cf8d 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liferea";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchurl {
     url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-77hZXT4+dkalBmhlNB5ScWCOC6TKhYavOFlQc382QG8=";
+    hash = "sha256-2onsqFod4wcVgRGsK9n0gTXFDAf8NyuQSpqGYmYrN1U=";
   };
 
   nativeBuildInputs = [
