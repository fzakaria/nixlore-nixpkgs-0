From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-saturn: 0-unstable-2026-11-17 -> 0-unstable-2026-12-08
Date: Thu, 10 Dec 2026 05:29:30 +0000
Message-ID: <600170.patch.de4d52e8f159@nixpkgs.nixlore.dev>
In-Reply-To: <600170@nixpkgs.nixlore.dev>
References: <600170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600170/commits/de4d52e8f159d77d5da139cf23fabec15674d849
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index 98934f543782..2a535c5be21a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "7126d65b83b65b4316736434ecca2f5ff4f1a3dd";
-    hash = "sha256-X7YRC+qEu45tZiHliPHcub1a7zOZThLp6OI5c6rG1ds=";
+    rev = "673f3e5bd5f410bb8a824f27fb591c904e365fcf";
+    hash = "sha256-bgEnDoYzVFMitmLvp1E6WVLgF3TTg7gdu1z42xw00oE=";
   };
 
   makefile = "Makefile";
