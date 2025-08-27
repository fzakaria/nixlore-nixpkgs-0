From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stb: switch license to mit or unlicense
Date: Wed, 27 Aug 2025 21:37:15 +0000
Message-ID: <437682.patch.4c475554d99c@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/4c475554d99c8ce39c85e8584e80afc8cb7d428b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nothings/stb/blob/master/LICENSE
---
 pkgs/by-name/st/stb/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index 1ecd89a52db9..881eff8b8bc1 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -44,7 +44,11 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Single-file public domain libraries for C/C++";
     homepage = "https://github.com/nothings/stb";
-    license = licenses.publicDomain;
+    license = with licenses; [
+      mit
+      # OR
+      unlicense
+    ];
     platforms = platforms.all;
     maintainers = [ ];
   };
