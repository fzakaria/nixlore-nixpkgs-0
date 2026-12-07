From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.104.0 -> 0.105.0
Date: Mon, 07 Dec 2026 03:49:29 +0000
Message-ID: <598586.patch.9d60c72c4a93@nixpkgs.nixlore.dev>
In-Reply-To: <598586@nixpkgs.nixlore.dev>
References: <598586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598586/commits/9d60c72c4a93d0bb1dcba57b2b5398a81f425258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index c1f7f4dc7545..82c87b50c616 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "0.104.0";
+  version = "0.105.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zGl7xxA+dd1dyJbqn08q4gLmo5EFnhYDzOI456UdeuY=";
+    hash = "sha256-rkYolu6p66JTBSeb29oPeiu7M4+IAyO6p1sF1rDzrOc=";
   };
 
-  vendorHash = "sha256-KpmBF3cgrGmoLcaGnzWfDAb3ZHpkwdFokkJVrNu9Xeo=";
+  vendorHash = "sha256-oZKSOOmLFaqvq/IVP6kXqRbSiZ0dLDyDhVdW3adl/eE=";
 
   ldflags = [
     "-s"
