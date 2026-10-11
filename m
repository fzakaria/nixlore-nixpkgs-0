From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-09-25 -> 0-unstable-2026-10-11
Date: Sun, 11 Oct 2026 21:33:47 +0000
Message-ID: <572975.patch.b51a3d23d702@nixpkgs.nixlore.dev>
In-Reply-To: <572975@nixpkgs.nixlore.dev>
References: <572975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572975/commits/b51a3d23d70297f533709504713ad34286b08070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 8cf2da22b91b..1f141dd07fb3 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-09-25";
+  version = "0-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "8f00f500912a847062de432e38765c7285483e62";
-    hash = "sha256-xUOH7Dbm1BW+sCUFOCP6lJnWYi9dMlCRHbYU1ngvYkM=";
+    rev = "135dfa6dfda5e7603d61e751b9ddd0cc42546bc3";
+    hash = "sha256-cBowNS0fYJhwcJ0dpNnAYJ9qPt1xLWiGnPgQYpVSPyM=";
   };
 
   makefile = "Makefile";
