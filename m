From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.krohnkite: 0.9.11.0 -> 0.9.11.1
Date: Sun, 29 Nov 2026 01:32:49 +0000
Message-ID: <594834.patch.7f2cfe301cf0@nixpkgs.nixlore.dev>
In-Reply-To: <594834@nixpkgs.nixlore.dev>
References: <594834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594834/commits/7f2cfe301cf0e3b77c098d2679bc8828321050b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/krohnkite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index 88a332ec77ce..9e04affd9085 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -9,16 +9,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "krohnkite";
-  version = "0.9.11.0";
+  version = "0.9.11.1";
 
   src = fetchFromCodeberg {
     owner = "anametologin";
     repo = "Krohnkite";
     rev = finalAttrs.version;
-    hash = "sha256-n3TQFLf4FeJjJ5on8U+VPFqZE553x+uKktsuRtWQZR4=";
+    hash = "sha256-GvmMtsZP8DzTjXVT1H3UAqxgEhcVxtxZ5KBAuGTRJEg=";
   };
 
-  npmDepsHash = "sha256-oyXwDSR6e0dKtvHTm2Y+/2Ad33UeqHWyEe/e1OAwTqo=";
+  npmDepsHash = "sha256-KurScPcdLUcNe/czL9QIxjPLmkeyHUDckHrMGDVFH1s=";
 
   dontWrapQtApps = true;
 
