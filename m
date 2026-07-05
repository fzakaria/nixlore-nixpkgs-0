From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.226 -> 1.8.229
Date: Sun, 05 Jul 2026 08:47:52 +0000
Message-ID: <538608.patch.c950d93be8af@nixpkgs.nixlore.dev>
In-Reply-To: <538608@nixpkgs.nixlore.dev>
References: <538608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538608/commits/c950d93be8afbf80cb6164b7836e08dce905384e
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Primarily patches for security vulnerabilities and subsequent bugfixes.

- https://github.com/freescout-help-desk/freescout/releases/tag/1.8.227
- https://github.com/freescout-help-desk/freescout/releases/tag/1.8.228
- https://github.com/freescout-help-desk/freescout/releases/tag/1.8.229
---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 20a2a42f6bad..d344c205fc2f 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.226";
+  version = "1.8.229";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-9fojG6S6yb2+W94cHrLuYIRjRL8JWspsj4bNE4QKSuk=";
+    hash = "sha256-oA/GWEhdqmXt7v6iRKqud75uUBj1a6nKN7EjaYF0USk=";
   };
 
   patches = [
