From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomnatong: 5.19 -> 5.20
Date: Wed, 11 Nov 2026 21:40:46 +0000
Message-ID: <586918.patch.c6b115c74c69@nixpkgs.nixlore.dev>
In-Reply-To: <586918@nixpkgs.nixlore.dev>
References: <586918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586918/commits/c6b115c74c69c0621a668460443f500ecd9923ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomnatong/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
index 301f343db514..a3a0edbf1a58 100644
--- a/pkgs/by-name/no/nomnatong/package.nix
+++ b/pkgs/by-name/no/nomnatong/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nomnatong";
-  version = "5.19";
+  version = "5.20";
 
   src = fetchFromGitHub {
     owner = "nomfoundation";
     repo = "font";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-INUpoldtvToaFsfmUIvu9wWHwqk24n9V83P10MZ5p1s=";
+    hash = "sha256-bil7hel86cjs9PwwsMhYeHE+Ee+vkg7HfxdeZuuoQ/M=";
   };
 
   nativeBuildInputs = [
