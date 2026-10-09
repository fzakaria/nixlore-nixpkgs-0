From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jetbrains-mono: use top-level `gftools`
Date: Fri, 09 Oct 2026 17:14:48 +0000
Message-ID: <572189.patch.63f9bce90402@nixpkgs.nixlore.dev>
In-Reply-To: <572189@nixpkgs.nixlore.dev>
References: <572189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572189/commits/63f9bce90402dc4064a4b9383899cd43a0749c7e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
index 304056e3332f..e0dfc010a425 100644
--- a/pkgs/by-name/je/jetbrains-mono/package.nix
+++ b/pkgs/by-name/je/jetbrains-mono/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  python3Packages,
+  gftools,
   installFonts,
 }:
 
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   env."PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION" = "python";
 
   nativeBuildInputs = [
-    python3Packages.gftools
+    gftools
     installFonts
   ];
 
