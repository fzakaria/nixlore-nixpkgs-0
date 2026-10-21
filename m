From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtype: 0.4 -> 0.5
Date: Wed, 21 Oct 2026 00:18:21 +0000
Message-ID: <576608.patch.d4ee2ec789d6@nixpkgs.nixlore.dev>
In-Reply-To: <576608@nixpkgs.nixlore.dev>
References: <576608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576608/commits/d4ee2ec789d6514f806daac9b9a89aafbd37ab7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtype/package.nix b/pkgs/by-name/wt/wtype/package.nix
index f11224d746e0..c68deea47a68 100644
--- a/pkgs/by-name/wt/wtype/package.nix
+++ b/pkgs/by-name/wt/wtype/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wtype";
-  version = "0.4";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "atx";
     repo = "wtype";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TfpzAi0mkXugQn70MISyNFOXIJpDwvgh3enGv0Xq8S4=";
+    hash = "sha256-1Qf35RPfaMusP1WeLcwmvfmnCmaG/WZBoIlOewZakc4=";
   };
 
   strictDeps = true;
