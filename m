From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-ge-bin: GE-Proton10-15 -> GE-Proton10-16
Date: Mon, 22 Sep 2025 10:30:08 +0000
Message-ID: <445189.patch.2b53fe213d41@nixpkgs.nixlore.dev>
In-Reply-To: <445189@nixpkgs.nixlore.dev>
References: <445189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445189/commits/2b53fe213d4145532bdaf50d14b9423eb838e590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b407125dcd8b80cd5450136c7a2fcfb246d8636a)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 0e73a2a7d840..cf14b1d3bd9a 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-ge-bin";
-  version = "GE-Proton10-15";
+  version = "GE-Proton10-16";
 
   src = fetchzip {
     url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}.tar.gz";
-    hash = "sha256-VS9oFut8Wz2sbMwtX5tZkeusLDcZP3FOLUsQRabaZ0c=";
+    hash = "sha256-pwnYnO6JPoZS8w2kge98WQcTfclrx7U2vwxGc6uj9k4=";
   };
 
   dontUnpack = true;
