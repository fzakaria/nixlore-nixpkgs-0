From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-cli: 1.2.0 -> 1.3.0
Date: Thu, 10 Dec 2026 06:29:14 +0000
Message-ID: <600182.patch.ffbc9e604dd4@nixpkgs.nixlore.dev>
In-Reply-To: <600182@nixpkgs.nixlore.dev>
References: <600182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600182/commits/ffbc9e604dd4415ee5e0676bf5156e54d481520e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderbird-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-cli/package.nix b/pkgs/by-name/th/thunderbird-cli/package.nix
index eed0ad304381..b3f7f463d5bf 100644
--- a/pkgs/by-name/th/thunderbird-cli/package.nix
+++ b/pkgs/by-name/th/thunderbird-cli/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "thunderbird-cli";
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
 
   npmWorkspace = "cli";
-  npmDepsHash = "sha256-XUm+rKsB757d9ptjwukncyrFvNT9PK1BNAQBVE6rIWE=";
+  npmDepsHash = "sha256-UsDAcmRue0DBYGs3RmALe0UB0j9gs1poe9rbQkYbcSE=";
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
   postInstall = ''
