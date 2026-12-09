From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokefinder: 4.4.2 -> 4.4.3
Date: Wed, 09 Dec 2026 02:42:14 +0000
Message-ID: <599674.patch.cb5673517e36@nixpkgs.nixlore.dev>
In-Reply-To: <599674@nixpkgs.nixlore.dev>
References: <599674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599674/commits/cb5673517e36917fc4d7b5c2994320c9338197bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokefinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
index a09359c44635..de2e4d03d1f7 100644
--- a/pkgs/by-name/po/pokefinder/package.nix
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pokefinder";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchFromGitHub {
     owner = "Admiral-Fish";
     repo = "PokeFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SPU+p49I6ts6D+pokQ/FAj2YD6t65jrGa/LSQFko8Vo=";
+    hash = "sha256-IiceVo27+WBaf/Nfn9ohKTdT8u9/a9biGLSeuLwhUvw=";
     fetchSubmodules = true;
   };
 
