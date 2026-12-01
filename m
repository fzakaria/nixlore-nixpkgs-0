From: "ExTrimmer" <77585390+ExTrimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdrangel: 7.27.2 -> 8.1.0
Date: Tue, 01 Dec 2026 23:26:09 +0000
Message-ID: <596333.patch.c948ff4b1c38@nixpkgs.nixlore.dev>
In-Reply-To: <596333@nixpkgs.nixlore.dev>
References: <596333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596333/commits/c948ff4b1c38ac80a52f6313bec1591e298a1cc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddd45cc3d8669d08347548675609e03526f06638)
(cherry picked from commit 82724b5a576efd5c5b3d4868ef709d227cfdc2e9)
---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 975120e18f49..cf4dea3d9cac 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "7.27.2";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hq43N6wK8qhGmVOWaslDcPMCLFznzdgziLZq0Ver/AI=";
+    hash = "sha256-lnXTxuRzpfZNU10mytpw6EnfqiN5DZMGHT9k4LSEipQ=";
   };
 
   __structuredAttrs = true;
