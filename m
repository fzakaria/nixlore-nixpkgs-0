From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtermcontrol: 3.11 -> 3.12
Date: Fri, 27 Nov 2026 06:23:02 +0000
Message-ID: <593985.patch.87f7e6e49076@nixpkgs.nixlore.dev>
In-Reply-To: <593985@nixpkgs.nixlore.dev>
References: <593985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593985/commits/87f7e6e490768e43484c41144c05852262ab0a43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtermcontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xtermcontrol/package.nix b/pkgs/by-name/xt/xtermcontrol/package.nix
index e63c06273cc0..13114d275d54 100644
--- a/pkgs/by-name/xt/xtermcontrol/package.nix
+++ b/pkgs/by-name/xt/xtermcontrol/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtermcontrol";
-  version = "3.11";
+  version = "3.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "JessThrysoee";
     repo = "xtermcontrol";
     tag = finalAttrs.version;
-    hash = "sha256-HS99l9APrW/1l3HwoGga81kX8CPosipISXtp+OnA1vU=";
+    hash = "sha256-+sLygwshLQKyqaZLzSPEy+VikSKFOS2E8Qah83wsTHE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
