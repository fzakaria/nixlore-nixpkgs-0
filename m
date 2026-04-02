From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.curses: 1.0.11 -> 1.0.12
Date: Thu, 02 Apr 2026 02:06:16 +0000
Message-ID: <505882.patch.55ab23944340@nixpkgs.nixlore.dev>
In-Reply-To: <505882@nixpkgs.nixlore.dev>
References: <505882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505882/commits/55ab23944340d33fc0bb55b083f503c749ac5ddb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/curses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/curses/default.nix b/pkgs/development/ocaml-modules/curses/default.nix
index fc16e9ac7f1f..7c1ed3636005 100644
--- a/pkgs/development/ocaml-modules/curses/default.nix
+++ b/pkgs/development/ocaml-modules/curses/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "curses";
-  version = "1.0.11";
+  version = "1.0.12";
 
   minimalOCamlVersion = "4.06";
 
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "mbacarella";
     repo = "curses";
     rev = finalAttrs.version;
-    hash = "sha256-tjBOv7RARDzBShToNLL9LEaU/Syo95MfwZunFsyN4/Q=";
+    hash = "sha256-g7YveFRuS+uTq8Ps8+cU93CRFOXW+fjJfs4rafTVmIg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
