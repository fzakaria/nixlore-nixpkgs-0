From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.krohnkite: 0.9.9.2 -> 0.9.11.0
Date: Thu, 05 Nov 2026 10:37:11 +0000
Message-ID: <583564.patch.3e63f18cf05a@nixpkgs.nixlore.dev>
In-Reply-To: <583564@nixpkgs.nixlore.dev>
References: <583564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583564/commits/3e63f18cf05a5f310f0325fa84bb91de71b764f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/krohnkite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index 9bb6802654d7..88a332ec77ce 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -9,16 +9,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "krohnkite";
-  version = "0.9.9.2";
+  version = "0.9.11.0";
 
   src = fetchFromCodeberg {
     owner = "anametologin";
     repo = "Krohnkite";
     rev = finalAttrs.version;
-    hash = "sha256-gulKg23BeWL270B2omRYJIuAHIsKu1cBVpimgButM9I=";
+    hash = "sha256-n3TQFLf4FeJjJ5on8U+VPFqZE553x+uKktsuRtWQZR4=";
   };
 
-  npmDepsHash = "sha256-6+meI602VKIzqunTOwNRLZOO7/LscjNm545icc2WN0c=";
+  npmDepsHash = "sha256-oyXwDSR6e0dKtvHTm2Y+/2Ad33UeqHWyEe/e1OAwTqo=";
 
   dontWrapQtApps = true;
 
