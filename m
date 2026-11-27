From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-11-11 -> 0-unstable-2026-11-25
Date: Fri, 27 Nov 2026 23:04:03 +0000
Message-ID: <594372.patch.e644c1995b09@nixpkgs.nixlore.dev>
In-Reply-To: <594372@nixpkgs.nixlore.dev>
References: <594372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594372/commits/e644c1995b09bb000c3890491b8cf8482546d27d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index 86db894a4150..bc8f0b7f8ace 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-11-11";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "0863ee3700978e826b0d95b72d4742e537a7325b";
-    hash = "sha256-kwQXuhPPACchfCqOiMWhxkDNBy1/o3EJTI51wSLMUc8=";
+    rev = "a91b1d311d4d57757282e0644a63bfd100d8d232";
+    hash = "sha256-Y18IQFx8eh1PoFznbHbO7qVnMKIMsRMqBAAh9CObMp0=";
     fetchSubmodules = true;
   };
 
