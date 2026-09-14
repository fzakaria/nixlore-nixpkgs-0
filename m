From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ron-lsp: 0.1.3 -> 0.1.4
Date: Mon, 14 Sep 2026 09:43:53 +0000
Message-ID: <563149.patch.c7a763ece72c@nixpkgs.nixlore.dev>
In-Reply-To: <563149@nixpkgs.nixlore.dev>
References: <563149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563149/commits/c7a763ece72c77b7f9b3edf501493a1c9bdea77a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ron-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
index 6574ebe385c2..a7eb22d36fc8 100644
--- a/pkgs/by-name/ro/ron-lsp/package.nix
+++ b/pkgs/by-name/ro/ron-lsp/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ron-lsp";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "jasonjmcghee";
     repo = "ron-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+fMV2J6S6+vRmdSsS6TtrCGxxOw+dgL4dEJWsJpB5bY=";
+    hash = "sha256-7mmwoAvUVf86xxTXuI6Zc44nrPJ4yRz+rmwJ61/Wil8=";
   };
 
-  cargoHash = "sha256-vJ0+M0Mg2ONfGcKqGs2hffMAdcgawra1cHWPeaqpo1w=";
+  cargoHash = "sha256-oysc13+FNF+IHVGYFV5MP5smaK9TtXXgDOhn7QmMPqs=";
 
   passthru.updateScript = nix-update-script { };
 
