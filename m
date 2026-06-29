From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.23.2 -> 0.23.7-lyrical
Date: Mon, 29 Jun 2026 00:18:58 +0000
Message-ID: <536485.patch.254e4ea1d52e@nixpkgs.nixlore.dev>
In-Reply-To: <536485@nixpkgs.nixlore.dev>
References: <536485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536485/commits/254e4ea1d52eabc352ce0d55290b1421e64d410a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 37d9f03fa53f..a09521ebad06 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.23.2";
+  version = "0.23.7-lyrical";
 
   src = fetchFromGitHub {
     owner = "introlab";
     repo = "rtabmap";
     tag = finalAttrs.version;
-    hash = "sha256-u9wswlFkGpPgJaBwSddnpv49wBAmkKRwWFO5jQ9/twA=";
+    hash = "sha256-rSN094tnR0GqCXkOUTry9Zk7tlWhKwNiIZDU4zTUNsw=";
   };
 
   # Fix boost 1.89 compatibility
