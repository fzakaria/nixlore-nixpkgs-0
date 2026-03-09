From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] kissat: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:40 +0000
Message-ID: <498095.patch.4a220ee51cc4@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/4a220ee51cc4e1a312ad914262c1bd43b183c014
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kissat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index 0fb85747b31e..6ba16a3bcd65 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdir=${placeholder "lib"}/lib
     includedir=\''${prefix}/include
 
-    Name: ${finalAttrs.pname}
+    Name: kissat
     Description: ${meta.description}
     Version: ${finalAttrs.version}
     Libs: -L\''${libdir} -lkissat
