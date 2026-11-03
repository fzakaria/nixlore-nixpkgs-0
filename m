From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-maker: 1.7 -> 1.8
Date: Tue, 03 Nov 2026 04:04:20 +0000
Message-ID: <582539.patch.cad3c40d311d@nixpkgs.nixlore.dev>
In-Reply-To: <582539@nixpkgs.nixlore.dev>
References: <582539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582539/commits/cad3c40d311dcfc4d0bd34a3b821edbcbecbd02a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-maker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 557f54970743..80fad5152a59 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "material-maker";
-  version = "1.7";
+  version = "1.8";
 
   src = fetchFromGitHub {
     owner = "RodZill4";
     repo = "material-maker";
     rev = finalAttrs.version;
-    hash = "sha256-/oBAbdYNfIeNKnv1NGP05Nk5G8gov1yqRsG0jnFMW/Y=";
+    hash = "sha256-/5VYiHtidBmonLrkcZeu2ZZErMptYQyfEIyRwOfYWsk=";
   };
 
   nativeBuildInputs = [ godot ];
