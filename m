From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghostty-bin: 1.3.0 -> 1.3.1
Date: Sat, 14 Mar 2026 07:30:28 +0000
Message-ID: <499769.patch.e0af455a01f9@nixpkgs.nixlore.dev>
In-Reply-To: <499769@nixpkgs.nixlore.dev>
References: <499769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499769/commits/e0af455a01f9378dd4438afbb67d40dacea2a6a7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf290e1f34b989c9050fba3d5cde987bc1426f07)
---
 pkgs/by-name/gh/ghostty-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty-bin/package.nix b/pkgs/by-name/gh/ghostty-bin/package.nix
index 63e8666ffbe6..afae1d74897a 100644
--- a/pkgs/by-name/gh/ghostty-bin/package.nix
+++ b/pkgs/by-name/gh/ghostty-bin/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ghostty-bin";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchurl {
     url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
-    hash = "sha256-U/6Y5wmCEYAIwDuf2/XfJlUip/22vfoY630NTNMdDMU=";
+    hash = "sha256-GM/ysKbO6Q7q2cfTBk6AiiUqQLryFKp1LB7LeTuPX2k=";
   };
 
   sourceRoot = ".";
