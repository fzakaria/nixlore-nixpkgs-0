From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] keyguard: 1.15.0 -> 1.15.1
Date: Mon, 13 Oct 2025 04:04:09 +0000
Message-ID: <451551.patch.31464936bc24@nixpkgs.nixlore.dev>
In-Reply-To: <451551@nixpkgs.nixlore.dev>
References: <451551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451551/commits/31464936bc24f86e928fdba7ff2c263840419e75
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 23451e2f7db3..812db254a1b9 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250915";
-    hash = "sha256-WAD8cZkaZbv3tyzKYEBH25g7x7xmdIWAnvMxnNKYpME=";
+    tag = "r20251012";
+    hash = "sha256-f3dKdoyosE7Ech1eB03XK/PPILAeLzF0XXo2oHa0oRI=";
   };
 
   postPatch = ''
