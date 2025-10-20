From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 1.5.0-unstable-2025-03-16 -> 1.6.0-unstable-2025-10-18
Date: Mon, 20 Oct 2025 08:17:34 +0000
Message-ID: <453780.patch.d887fbdc31c0@nixpkgs.nixlore.dev>
In-Reply-To: <453780@nixpkgs.nixlore.dev>
References: <453780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453780/commits/d887fbdc31c0e88b50b97a0da8f161221ebb399b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index b08fd258bfe3..2c6f7e16c770 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "1.5.0-unstable-2025-03-16";
+  version = "1.6.0-unstable-2025-10-18";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "8e525acdfd439995f3e8e26d5a802fc4ad95d24c";
-    hash = "sha256-ai2R8scP++tdPh303RAl0qdIpehzFoyykAuAyl2w3MA=";
+    rev = "9d4bc47584bfeced9de708fe00f5629ac4689db5";
+    hash = "sha256-NHOsmRfdBXN59lGZAlDzwEqEkekZaux3shaGhP87Rdc=";
   };
 
   strictDeps = true;
