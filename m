From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oculante: 0.9.2.1-unstable-2025-10-08 -> 0.9.6
Date: Sun, 18 Oct 2026 10:51:44 +0000
Message-ID: <575562.patch.5d7905ccda6c@nixpkgs.nixlore.dev>
In-Reply-To: <575562@nixpkgs.nixlore.dev>
References: <575562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575562/commits/5d7905ccda6cd090371e29ecf3f5e13b2c788015
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oculante/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index f1c0f2df5c3f..690719440bf3 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oculante";
-  version = "0.9.2.1-unstable-2025-10-08";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "woelper";
     repo = "oculante";
-    rev = "51b9f70b35e09850baee85971720b8d3ac49c80b";
-    hash = "sha256-YTrUucO1Fq2TgnV/HHkx2fcHvBupeoMpiBSwqIvyHaQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-gM5wUEhake17TBKl7AEdc67XYTPMm12n2CzDdvr7bXk=";
   };
 
-  cargoHash = "sha256-Bn2HxmFiqOeb3oUnUL/K0SahcFWRlY9RrbGU4orQz+Y=";
+  cargoHash = "sha256-0/t4NbRALcQ7Ma05wW5YLliFSBXdPRPkr2AecOOYRdY=";
 
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
