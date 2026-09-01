From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] kdePackages.karousel: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:18 +0000
Message-ID: <558890.patch.3beb3aabec1a@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/3beb3aabec1a6615bee93147583fc246b72a5cf9
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/karousel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/third-party/karousel/default.nix b/pkgs/kde/third-party/karousel/default.nix
index f338a5be0d0d..4c4bacdb42a5 100644
--- a/pkgs/kde/third-party/karousel/default.nix
+++ b/pkgs/kde/third-party/karousel/default.nix
@@ -5,7 +5,7 @@
   kpackage,
   kwin,
   nodejs,
-  typescript,
+  typescript_5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     kpackage
     nodejs
-    typescript
+    typescript_5
   ];
   buildInputs = [ kwin ];
   dontWrapQtApps = true;
