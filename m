From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antidote: 2.3.0 -> 2.4.0
Date: Wed, 02 Dec 2026 01:12:41 +0000
Message-ID: <596365.patch.219aa8cafc03@nixpkgs.nixlore.dev>
In-Reply-To: <596365@nixpkgs.nixlore.dev>
References: <596365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596365/commits/219aa8cafc03c33d16f287f13dd891440d2df8f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antidote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antidote/package.nix b/pkgs/by-name/an/antidote/package.nix
index 1cd59589f8cb..dcb113c3b929 100644
--- a/pkgs/by-name/an/antidote/package.nix
+++ b/pkgs/by-name/an/antidote/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.3.0";
+  version = "2.4.0";
   pname = "antidote";
 
   src = fetchFromGitHub {
     owner = "mattmc3";
     repo = "antidote";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qPkXbKm0EEivwtQyuVcKPfQYPAJ4MDY/9h3dMzUmDqI=";
+    hash = "sha256-lWEMDaiVnTS+ce0alCyz/oGx8ZOf40tFzvHKQm9x+AI=";
   };
 
   dontPatch = true;
