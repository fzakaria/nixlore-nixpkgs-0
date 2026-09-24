From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammaray: 3.4.0 -> 3.4.1
Date: Thu, 24 Sep 2026 01:41:40 +0000
Message-ID: <566372.patch.11476ff85563@nixpkgs.nixlore.dev>
In-Reply-To: <566372@nixpkgs.nixlore.dev>
References: <566372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566372/commits/11476ff85563e658b5cb02c5616330ac7fbf5e71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebd7b65563fc031a063358b81bfffc0bd9334976)
---
 pkgs/by-name/ga/gammaray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gammaray/package.nix b/pkgs/by-name/ga/gammaray/package.nix
index 8390fee48354..8debcafd17ce 100644
--- a/pkgs/by-name/ga/gammaray/package.nix
+++ b/pkgs/by-name/ga/gammaray/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammaray";
-  version = "3.4.0";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sxzYp6+x06cb67f+Mi2hc4kGhYGvIctLGJdjjyGTrjs=";
+    hash = "sha256-JgAzrYjLLa8R2SRBLfWYhizNUoF/tb9TbBdzzLNOqtE=";
   };
 
   nativeBuildInputs = [
