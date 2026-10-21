From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leaf-markdown-viewer: 1.28.3 -> 1.29.1
Date: Wed, 21 Oct 2026 19:54:10 +0000
Message-ID: <576977.patch.a20e7617cbf5@nixpkgs.nixlore.dev>
In-Reply-To: <576977@nixpkgs.nixlore.dev>
References: <576977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576977/commits/a20e7617cbf54382cfa83d26abfcacad5de33f3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leaf-markdown-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leaf-markdown-viewer/package.nix b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
index f4ff36f11f6d..6c204a6f4128 100644
--- a/pkgs/by-name/le/leaf-markdown-viewer/package.nix
+++ b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leaf-markdown-viewer";
-  version = "1.28.3";
+  version = "1.29.1";
 
   src = fetchFromGitHub {
     owner = "RivoLink";
     repo = "leaf";
     tag = finalAttrs.version;
-    hash = "sha256-C37w35/PvokDEMaIwgSJ9GtAKkYRi1vNP7BfdTwTFCo=";
+    hash = "sha256-+J8c6aoM2GqZMJe2XUiY4A6T1qqw1s1+kVMhdHKSt8o=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-OaG6LXKG2kda/Q1/jEBtetUGaX7YC8KwgI+MAd3Q9yg=";
+  cargoHash = "sha256-pbzCRd6BoImGL2DXInGRiiobk1CnMEmmeH1tetzNLnQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
