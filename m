From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: 3.3.3 -> 3.3.4
Date: Fri, 27 Nov 2026 06:32:57 +0000
Message-ID: <593987.patch.72af93b4ec17@nixpkgs.nixlore.dev>
In-Reply-To: <593987@nixpkgs.nixlore.dev>
References: <593987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593987/commits/72af93b4ec175f9cafed2fcd3a55ff62d0348a6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index ff2d91ffd49b..0e6860b638c9 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasm";
-  version = "3.3.3";
+  version = "3.3.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EdouardBERGE";
     repo = "rasm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V+plrsgwfNl+laGAKBujmo1RaaAI9O6TCTG4Tml8hpc=";
+    hash = "sha256-4wxdusSPDGUvA9e7LDBy5WaR4+UqEOmwogcL4IXW/Ew=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
