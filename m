From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoshimi: 2.3.6.5 -> 2.3.6.6
Date: Mon, 23 Nov 2026 22:08:08 +0000
Message-ID: <592297.patch.0af6bd852fa4@nixpkgs.nixlore.dev>
In-Reply-To: <592297@nixpkgs.nixlore.dev>
References: <592297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592297/commits/0af6bd852fa406d26b91e90a1c4cb3f1d9608499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoshimi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yoshimi/package.nix b/pkgs/by-name/yo/yoshimi/package.nix
index a52785fb8b97..450b06d2282a 100644
--- a/pkgs/by-name/yo/yoshimi/package.nix
+++ b/pkgs/by-name/yo/yoshimi/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yoshimi";
-  version = "2.3.6.5";
+  version = "2.3.6.6";
 
   src = fetchFromGitHub {
     owner = "Yoshimi";
     repo = "yoshimi";
     tag = finalAttrs.version;
-    hash = "sha256-ZlabEfDt/94kXPI1DbkykdFGfqf0csH/Cad3OBtyUf0=";
+    hash = "sha256-RJzJLIRQEr92SnIdzFYG/sQTJEMWZnrOR/EV/JHrhUI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
