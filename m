From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/93] artalk: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:59 +0000
Message-ID: <516961.patch.454418b67cc4@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/454418b67cc4d1e494d7eaf11d0a2f224be02da2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index dae963ad3d85..8862db326e45 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -24,7 +24,7 @@ let
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
-    pname = "${pname}-frontend";
+    pname = "artalk-frontend";
 
     inherit src version;
 
