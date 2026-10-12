From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.16 -> 3.8.18
Date: Mon, 12 Oct 2026 13:45:17 +0000
Message-ID: <573202.patch.0673ee4ec8f5@nixpkgs.nixlore.dev>
In-Reply-To: <573202@nixpkgs.nixlore.dev>
References: <573202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573202/commits/0673ee4ec8f551a7d4fb36c69717d1a06536c6b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index 9d3dcd0ff263..74632e30dbcb 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.16";
+  version = "3.8.18";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-ayfU9ljovytto6NxVFkMedDVYnHNAQebdtys1C/7JBE=";
+    hash = "sha256-0aZMyYC7Ze+DQLZQ/AsTpkjaE3tLePrjly00e66M8dY=";
   };
 
   __structuredAttrs = true;
