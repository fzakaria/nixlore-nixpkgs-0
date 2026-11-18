From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-cli-bridge: 1.1.0 -> 1.2.0
Date: Wed, 18 Nov 2026 23:33:09 +0000
Message-ID: <590156.patch.5f8404129c04@nixpkgs.nixlore.dev>
In-Reply-To: <590156@nixpkgs.nixlore.dev>
References: <590156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590156/commits/5f8404129c045e98cfe3c18c2794ea1563afd9d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderbird-cli-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-cli-bridge/package.nix b/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
index bb14171d5d3d..8734c40ddc34 100644
--- a/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
+++ b/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "thunderbird-cli-bridge";
-  version = "1.1.0";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -15,14 +15,14 @@ buildNpmPackage (finalAttrs: {
     owner = "vitalio-sh";
     repo = "thunderbird-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WSbczKPxTyaSqYeI8WYKpo983sfJWa7QCYbElMetUqY=";
+    hash = "sha256-jglSjseZXA5c2yRdIWkvNZHbQukPtey/jdvhltLCJX0=";
   };
 
   forceEmptyCache = true;
   dontNpmBuild = true;
 
   npmWorkspace = "bridge";
-  npmDepsHash = "sha256-1+VkzCrLZvL7XUxoK/AazwSR3yLqgZ4CGJwDAJ2e+5U=";
+  npmDepsHash = "sha256-XUm+rKsB757d9ptjwukncyrFvNT9PK1BNAQBVE6rIWE=";
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
   postInstall = ''
