From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-saturn: 0-unstable-2026-11-02 -> 0-unstable-2026-11-17
Date: Wed, 18 Nov 2026 22:01:57 +0000
Message-ID: <590096.patch.9d9bdaba904f@nixpkgs.nixlore.dev>
In-Reply-To: <590096@nixpkgs.nixlore.dev>
References: <590096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590096/commits/9d9bdaba904fedb473ce55b683a004bc11254d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index 1d58dc56d714..98934f543782 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-11-02";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "30f4c12072d265c9e553dcb29386059114945dea";
-    hash = "sha256-cWNFqYcS02LCv1lq1v4lt0duOZIIzbd8I+2lLHUGkMA=";
+    rev = "7126d65b83b65b4316736434ecca2f5ff4f1a3dd";
+    hash = "sha256-X7YRC+qEu45tZiHliPHcub1a7zOZThLp6OI5c6rG1ds=";
   };
 
   makefile = "Makefile";
