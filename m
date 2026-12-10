From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-cli-bridge: 1.2.0 -> 1.3.0
Date: Thu, 10 Dec 2026 06:34:34 +0000
Message-ID: <600185.patch.6696f541dd3d@nixpkgs.nixlore.dev>
In-Reply-To: <600185@nixpkgs.nixlore.dev>
References: <600185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600185/commits/6696f541dd3d4abbff978e8d64aff00900da7571
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderbird-cli-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-cli-bridge/package.nix b/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
index 8734c40ddc34..b30ddfc3073c 100644
--- a/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
+++ b/pkgs/by-name/th/thunderbird-cli-bridge/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "thunderbird-cli-bridge";
-  version = "1.2.0";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -15,14 +15,14 @@ buildNpmPackage (finalAttrs: {
     owner = "vitalio-sh";
     repo = "thunderbird-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jglSjseZXA5c2yRdIWkvNZHbQukPtey/jdvhltLCJX0=";
+    hash = "sha256-n3aanZmpP7gZwTzqnHHE2Xr8v2lhyS2BMZE7x3xp8nc=";
   };
 
   forceEmptyCache = true;
   dontNpmBuild = true;
 
   npmWorkspace = "bridge";
-  npmDepsHash = "sha256-XUm+rKsB757d9ptjwukncyrFvNT9PK1BNAQBVE6rIWE=";
+  npmDepsHash = "sha256-UsDAcmRue0DBYGs3RmALe0UB0j9gs1poe9rbQkYbcSE=";
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
   postInstall = ''
