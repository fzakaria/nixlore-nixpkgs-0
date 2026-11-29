From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taradino-shareware: 20251222 -> 20261129
Date: Sun, 29 Nov 2026 14:46:37 +0000
Message-ID: <595066.patch.2660c4fc7da9@nixpkgs.nixlore.dev>
In-Reply-To: <595066@nixpkgs.nixlore.dev>
References: <595066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595066/commits/2660c4fc7da9bf9b2967786489fd24e22a02890b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taradino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index a6c749717895..7952b47c4ae2 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taradino" + lib.optionalString buildShareware "-shareware";
-  version = "20251222";
+  version = "20261129";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "taradino";
     tag = finalAttrs.version;
-    hash = "sha256-nB6FNET9OCgK7xqku5gaXfuaIIhYPj8Lo03gINCZSFI=";
+    hash = "sha256-Cbe/fLIPxhZ0E9XVmtLuyv+7j4iw1mbzy7O7Qgk6dcE=";
   };
 
   strictDeps = true;
