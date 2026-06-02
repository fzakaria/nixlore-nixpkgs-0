From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fontconfig: add expat to propagatedBuildInputs
Date: Tue, 02 Jun 2026 22:30:49 +0000
Message-ID: <527320.patch.55d225453e03@nixpkgs.nixlore.dev>
In-Reply-To: <527320@nixpkgs.nixlore.dev>
References: <527320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527320/commits/55d225453e03f4e831f175ca64f62c680e6d2a34
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is listed in the pkg-config Requires, so it is needed.
---
 pkgs/development/libraries/fontconfig/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index dee1e197dd6e..6441985fdfe0 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -41,12 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    expat
-  ];
-
   propagatedBuildInputs = [
     freetype
+    expat
   ];
 
   postPatch = ''
