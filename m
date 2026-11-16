From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-10-29 -> 0-unstable-2026-11-11
Date: Mon, 16 Nov 2026 12:08:33 +0000
Message-ID: <588983.patch.4ae7a027e040@nixpkgs.nixlore.dev>
In-Reply-To: <588983@nixpkgs.nixlore.dev>
References: <588983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588983/commits/4ae7a027e0402fe9949d74748eae6ba31f4e083b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index ee226adf95cc..86db894a4150 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "b93001ed50c8b34e6ead4eed713c2005a80386e4";
-    hash = "sha256-MzGXESJfTl0gJb1/y5tldLNScId9gO66LrDyP178l94=";
+    rev = "0863ee3700978e826b0d95b72d4742e537a7325b";
+    hash = "sha256-kwQXuhPPACchfCqOiMWhxkDNBy1/o3EJTI51wSLMUc8=";
     fetchSubmodules = true;
   };
 
